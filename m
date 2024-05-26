From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk22: add updateScript
Date: Sun, 26 May 2024 15:39:44 +0000
Message-ID: <306616.rc1615234586@nixpkgs.nixlore.dev>
In-Reply-To: <306616.r2079662437@nixpkgs.nixlore.dev>
References: <306616@nixpkgs.nixlore.dev> <306616.r2079662437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306616#discussion_r1615234586
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/JavaGetVersion.java b/pkgs/development/compilers/openjdk/JavaGetVersion.java
> @@ -0,0 +1,8 @@
> +

Is there a particular reason why the updater is not written in bash or python other than dog fooding?

It makes it a lot harder for general contributions to use it.
