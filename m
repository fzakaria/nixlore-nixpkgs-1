From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Fri, 06 Dec 2024 20:04:47 +0000
Message-ID: <362278.rc1873917100@nixpkgs.nixlore.dev>
In-Reply-To: <362278.rc1873307186@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.rc1873307186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1873917100
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuget-to-json/nuget-to-json.sh b/pkgs/by-name/nu/nuget-to-json/nuget-to-json.sh
> @@ -0,0 +1,119 @@
> +#!@runtimeShell@

Actually, I've been thinking about this, and I think I'd rather leave `nuget-to-nix` as it is and add new features into `nuget-to-json`.

That should be another incentive for people to migrate to the JSON based ones, maintaining both the nix and JSON output wouldn't be a good use of resources considering the long term objective is to get rid of the nix based ones anyways.
