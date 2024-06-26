From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 16.11.5 -> 17.1.1
Date: Wed, 26 Jun 2024 10:47:07 +0000
Message-ID: <313984.rc1654591166@nixpkgs.nixlore.dev>
In-Reply-To: <313984.rc1617124381@nixpkgs.nixlore.dev>
References: <313984@nixpkgs.nixlore.dev> <313984.rc1617124381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313984#discussion_r1654591166
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/gitlab-shell/go-1_21.patch b/pkgs/applications/version-management/gitlab/gitlab-shell/go-1_21.patch
> @@ -0,0 +1,182 @@
> [...]
> ++++ b/go.mod
> +@@ -1,6 +1,8 @@
> + module gitlab.com/gitlab-org/gitlab-shell/v14
> + 
> +-go 1.20
> ++go 1.21
> ++
> ++toolchain go1.22.3

Good to know. Fortunately, the patch is no longer needed.
