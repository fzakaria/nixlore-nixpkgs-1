From: "joygnu" <joygnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noriskclient-launcher: init at 0.5.16
Date: Mon, 11 Nov 2024 22:02:50 +0000
Message-ID: <350966.c2469148984@nixpkgs.nixlore.dev>
In-Reply-To: <350966@nixpkgs.nixlore.dev>
References: <350966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350966#issuecomment-2469148984
X-GitHub-Login: joygnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cleared the `~/.local/share/noriskclient` directory and tried reinstalling the client, but now I'm encountering this error:

```
[11-11-2024 22:50:00] | ERROR | Could not start dynamically linked executable: /home/joy/.local/share/noriskclient/runtimes/21/jdk-21.0.5+11-jre/bin/java
NixOS cannot run dynamically linked executables intended for generic Linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```

When I enable `nix-ld`, I receive another error:

```
[11-11-2024 22:53:03] | ERROR | Failed to launch client: Process exited with non-zero code: 255
```
Here are the full logs: https://kappa.lol/rbFRa

This is the content of `/home/joy/.local/share/noriskclient/gameDir/1.21/crash-reports/crash-2024-11-11_23.06.09-client.txt`: https://kappa.lol/M3YCm @genga898
