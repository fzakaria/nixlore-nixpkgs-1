From: "Anomalocaridid" <Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Mon, 27 May 2024 03:17:44 +0000
Message-ID: <297434.c2132569398@nixpkgs.nixlore.dev>
In-Reply-To: <297434@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#issuecomment-2132569398
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated to try this out and I got a hash mismatch error:
```
building the system configuration...
error: hash mismatch in fixed-output derivation '/nix/store/ymq3zqnq2mv3szrk52gxqhzjcvbd0hgf-source.drv':
         specified: sha256-UoVZ6wG3zY7e6vl7O4cm9JOEAUJDCVEwDaTYHnYrpUY=
            got:    sha256-tlpTmtEDEriJgY6Xl9f9omnkGtVK9lwDY9u8vh9u7QA=
error: 1 dependencies of derivation '/nix/store/mxrm3d5cvmr4ph00nqcy2w5xy781qj2n-zig-packages.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hwdcxwhar01jzfwyf775mara820apzp3-ly-0.6.0-unstable-2024-05-10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/biqaff8dkah23r09xclgx0baindsavsf-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fj48jwvdcz1vkma4xpcrrpmw3cgdgz8c-ly-0.6.0-unstable-2024-05-10_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bc9nn8dv98fm4nqja17p0j4kr1y1xlhq-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/65nanvj2db8xj7iskrh2jc37x379gasy-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6v8jyh1dcpddy5100wlja17in4x1hs30-nixos-system-home-pc-24.11pre-git.drv' failed to build
```
