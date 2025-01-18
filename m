From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-make: 0.37.23 -> 0.37.24
Date: Sat, 18 Jan 2025 16:51:29 +0000
Message-ID: <374845.c2599785490@nixpkgs.nixlore.dev>
In-Reply-To: <374845@nixpkgs.nixlore.dev>
References: <374845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374845#issuecomment-2599785490
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[check-nix-format.yml](https://github.com/NixOS/nixpkgs/actions/workflows/check-nix-format.yml) is failing with github server error?

```console
> nix develop --command nixfmt pkgs/by-name/ca/cargo-make/package.nix
> git diff
# Nothing
```


https://github.com/NixOS/nixpkgs/actions/runs/12845747042

```
An unexpected error has occurred and we've been automatically notified. Errors are sometimes temporary, so please try again.

If the problem persists, please check whether the Actions service is operating normally at https://githubstatus.com/. If not, please try again once the outage has been resolved.

Should you need to contact Support, please visit https://support.github.com/contact and include request ID: 93A3:3154DE:D577:11D96:678BDA27
```
