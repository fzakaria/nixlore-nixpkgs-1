From: "Genei180" <Genei180@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine: what(): No such node (root.devices) on Switch
Date: Mon, 31 Mar 2025 12:09:06 +0000
Message-ID: <394003.c2766029889@nixpkgs.nixlore.dev>
In-Reply-To: <394003@nixpkgs.nixlore.dev>
References: <394003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394003#issuecomment-2766029889
X-GitHub-Login: Genei180
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The output of `nix-shell -p nix-info --run "nix-info -m"` is posted in the Issue Under "System Metadata".
For your Convinience:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.11 (Vicuña), 24.11.20240531.57610d2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/5jgh89kgmrb687c254wxdac4cj5hqjw8-source`
```
Version of Sunshine via `sunshine --version` shows:
```
[gamepad] -- [switch]
[2025:03:31:14:08:44]: Info: Sunshine version: 0.23.1
```

Interestingly, when starting sunshine via sudo as root, on the Home Sections it Mentions that a New Version should be Available.
Maybe it's a misunderstanding from my side, but I thought NixOS will Install the Most Recent Package.
So my understanding is that just no new Package is Available in Nix Stable yet?
