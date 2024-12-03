From: "34j" <34j@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `unstable.vscode` with `NIXOS_OZONE_WL=1` no longer accepts a file argument
Date: Tue, 03 Dec 2024 06:22:59 +0000
Message-ID: <361330.c2513662318@nixpkgs.nixlore.dev>
In-Reply-To: <361330@nixpkgs.nixlore.dev>
References: <361330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361330#issuecomment-2513662318
X-GitHub-Login: 34j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for submitting a PR containing a bug. (#358620) I can confirm that
```shell
code --enable-wayland-ime /tmp/bar
```
does not work but
```shell
code --enable-wayland-ime=true /tmp/bar
```
**works** (in 24.05) so I would like to propose adding `=true`
