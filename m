From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fleetctl: init at 4.64.1
Date: Sat, 01 Mar 2025 19:51:18 +0000
Message-ID: <385845.c2692385614@nixpkgs.nixlore.dev>
In-Reply-To: <385845@nixpkgs.nixlore.dev>
References: <385845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385845#issuecomment-2692385614
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage ./cmd/fleetctl
       > buildPhase completed in 1 minutes 3 seconds
       > Running phase: checkPhase
       > Failed to create history file: open /var/empty/.goquery/history: no such file or directory2025/03/01 19:50:02 90 <nil>
       > FAIL      github.com/fleetdm/fleet/v4/cmd/fleetctl        0.652s
       > FAIL
```
