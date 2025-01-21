From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] ROS stuff: part 1
Date: Tue, 21 Jan 2025 12:41:03 +0000
Message-ID: <355629.rc1923659524@nixpkgs.nixlore.dev>
In-Reply-To: <355629.patch.63b225f1f801@nixpkgs.nixlore.dev>
References: <355629@nixpkgs.nixlore.dev> <355629.patch.63b225f1f801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355629#discussion_r1923659524
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rosdistro/default.nix b/pkgs/development/python-modules/rosdistro/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  pname = "rosdistro";
> +  version = "1.0.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ros-infrastructure";
> +    repo = "rosdistro";
> +    rev = "refs/tags/${version}";

```suggestion
    tag = "${version}";
```
