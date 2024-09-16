From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Mon, 16 Sep 2024 14:27:17 +0000
Message-ID: <336824.rc1761272184@nixpkgs.nixlore.dev>
In-Reply-To: <336824.rc1761208018@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev> <336824.rc1761208018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#discussion_r1761272184
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avalonia/package.nix b/pkgs/by-name/av/avalonia/package.nix

I'm not sure on how to do this on `by-name` either to be honest, but I think we wouldn't want an `avalonia` pointing to the latest version since the person packaging would usually just replicate what has been found on the `.csproj`.

And having an `avalonia` package pointing to the latest major would be harmful because when upgrading avalonia to a new major we'd indirectly break a bunch of packages and therefore generating more maintainer churn.
