From: "mastermach50" <mastermach50@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Several issues with `cinny` and `cinny-desktop`
Date: Thu, 25 Jan 2024 12:34:25 +0000
Message-ID: <283756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283756
X-GitHub-Login: mastermach50
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently there are two packages for cinny, `cinny` and `cinny-desktop`. `cinny` has 2 listed maintainers - @wahjava and @ashkitten but is does not output any executable. Meanwhile `cinny-desktop` has no listed mainters but it is the package that outputs the `cinny` executable.

Also `cinny-desktop` does not run properly due to the following bug 

### Describe the bug
cinny-desktop package when run without sudo produces a blank window with a grey background (grey color probably due to dark theme). The package only runs properly if run as root.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `cinny-desktop`
2. Run `cinny` from terminal or from any launcher

### Expected behavior
Cinny runs properly and you will see the option to sign in (if not already signed in)

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/64970593/5a995a34-25a5-40c6-8512-0c9237007d33)

### Additional context
While trying to find a solution for this issue I came across this similar issue
https://github.com/NixOS/nixpkgs/issues/212064 but the solution specified there did not work for me.
Infact using `WEBKIT_DISABLE_COMPOSITING_MODE=1` produces a blank white screen.


### Notify maintainers

Maintainers already mentioned.

People who edited these packages most recently (3 months ago as of writing this)
@wegank @pbsds 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.67, NixOS, 23.11 (Tapir), 23.11.1779.cf28ee258fd5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283756
