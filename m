From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: missing portals if autologin enabled
Date: Sun, 15 Jun 2025 22:02:20 +0000
Message-ID: <411781.c2974713893@nixpkgs.nixlore.dev>
In-Reply-To: <411781@nixpkgs.nixlore.dev>
References: <411781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411781#issuecomment-2974713893
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`journalctl -eu cosmic-greeter-daemon.service` gives me the following output:
```
systemd[1]: Starting cosmic-greeter-daemon.service...
systemd[1]: Started cosmic-greeter-daemon.service.
cosmic-greeter-daemon[1142]: [2025-06-15T21:40:19Z ERROR cosmic_greeter_daemon] failed to create cosmic-theme mode helper: Io(Os { code: 13, kind: PermissionDenied, message: "Permission denied" })
cosmic-greeter-daemon[1142]: [2025-06-15T21:40:19Z ERROR cosmic_greeter_daemon] failed to create cosmic-theme config helper: Io(Os { code: 13, kind: PermissionDenied, message: "Permission denied" })
cosmic-greeter-daemon[1142]: [2025-06-15T21:40:19Z ERROR cosmic_greeter_daemon] failed to create cosmic-bg state helper: Io(Os { code: 13, kind: PermissionDenied, message: "Permission denied" })
cosmic-greeter-daemon[1142]: [2025-06-15T21:40:19Z ERROR cosmic_greeter_daemon] failed to create cosmic-comp config handler: Permission denied (os error 13)
cosmic-greeter-daemon[1142]: [2025-06-15T21:40:19Z ERROR cosmic_greeter_daemon] failed to create CosmicAppletTime config handler: Io(Os { code: 13, kind: PermissionDenied, message: "Permission denied" })
```
are those errors... fine?
