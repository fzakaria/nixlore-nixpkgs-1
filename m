From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] segger-jlink: 810 -> 824, add Darwin support
Date: Fri, 30 May 2025 18:30:26 +0000
Message-ID: <397211.c2923120114@nixpkgs.nixlore.dev>
In-Reply-To: <397211@nixpkgs.nixlore.dev>
References: <397211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397211#issuecomment-2923120114
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Command: `nixpkgs-review pr 397211 --extra-nixpkgs-config '{ allowUnfree = true; segger-jlink.acceptLicense = true; permittedInsecurePackages = [ "segger-jlink-qt4-824" ]; }'`

There seems to be a problem with that command:
```sh
       error: undefined variable 'segger-jlink-qt4-824'
       at /private/tmp/nix-shell-40621-0/tmpoxwiv_p3.nix:8:93:
            7|   # allowInsecurePredicate = x: true;
            8| } // { allowUnfree = true; segger-jlink.acceptLicense = true; permittedInsecurePackages = [ segger-jlink-qt4-824 ]; }
             |                                                                                             ^
            9|
```
