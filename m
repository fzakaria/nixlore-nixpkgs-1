From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] ROS stuff: part 1
Date: Tue, 21 Jan 2025 12:40:24 +0000
Message-ID: <355629.rc1923658567@nixpkgs.nixlore.dev>
In-Reply-To: <355629.patch.dd5d1a9cbce7@nixpkgs.nixlore.dev>
References: <355629@nixpkgs.nixlore.dev> <355629.patch.dd5d1a9cbce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355629#discussion_r1923658567
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catkin-tools/default.nix b/pkgs/development/python-modules/catkin-tools/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  pname = "catkin-tools";
> +  version = "0.9.4";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "catkin";
> +    repo = "catkin_tools";
> +    rev = "refs/tags/${version}";

```suggestion
    tag = "${version}";
```
