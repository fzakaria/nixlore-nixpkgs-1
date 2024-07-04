From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awatcher: init at 0.3.0
Date: Thu, 04 Jul 2024 09:41:39 +0000
Message-ID: <287858.rc1665443617@nixpkgs.nixlore.dev>
In-Reply-To: <287858.patch.dd723b0155eb@nixpkgs.nixlore.dev>
References: <287858@nixpkgs.nixlore.dev> <287858.patch.dd723b0155eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287858#discussion_r1665443617
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awatcher/package.nix b/pkgs/by-name/aw/awatcher/package.nix
> @@ -0,0 +1,51 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +, openssl
> +, pkg-config
> +, gnomeSupport ? true
> +, kwinSupport ? true

```suggestion
```
there are no extra dependencies for those, so we can just compile them all the time
