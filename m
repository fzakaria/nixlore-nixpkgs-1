From: "baileylu121" <baileylu121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.rosbags: init at 0.10.11
Date: Thu, 12 Jun 2025 22:52:22 +0000
Message-ID: <416210.rc2143781494@nixpkgs.nixlore.dev>
In-Reply-To: <416210.patch.d600ebaa1bf5@nixpkgs.nixlore.dev>
References: <416210@nixpkgs.nixlore.dev> <416210.patch.d600ebaa1bf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416210#discussion_r2143781494
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rosbags/default.nix b/pkgs/development/python-modules/rosbags/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  pname = "rosbags";
> +  version = "0.10.10";
> +  pyproject = true;
> +
> +  src = fetchFromGitLab {
> +    owner = "ternaris";
> +    repo = "rosbags";
> +    rev = "v${version}";

See previous comment about `tag`
