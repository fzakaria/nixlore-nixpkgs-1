From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Mon, 16 Sep 2024 20:17:54 +0000
Message-ID: <336824.rc1761855220@nixpkgs.nixlore.dev>
In-Reply-To: <336824.rc1761208018@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev> <336824.rc1761208018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#discussion_r1761855220
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avalonia/package.nix b/pkgs/by-name/av/avalonia/package.nix

> Even just doing `11.0.10` -> `11.0.11` broke `nugetmods-app`, requiring this hack:
> 
> https://github.com/NixOS/nixpkgs/blob/b768ee8f6e592a4e8a680068e27506bae9d69b22/pkgs/by-name/ne/nexusmods-app/package.nix#L47

Yeah, I guess their semver doesn't consider changing dependencies as breaking changes (which makes sense I guess).
Maybe this will only work when we have Avalonia *and* its dependencies packaged in nixpkgs.
