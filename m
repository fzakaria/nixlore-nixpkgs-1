From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: Allow passing `{host,build}Platform` directly + Nixpkgs fn docs
Date: Thu, 04 Jul 2024 18:16:50 +0000
Message-ID: <324614.rc1665986248@nixpkgs.nixlore.dev>
In-Reply-To: <324614.patch.96898b50f72b@nixpkgs.nixlore.dev>
References: <324614@nixpkgs.nixlore.dev> <324614.patch.96898b50f72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324614#discussion_r1665986248
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/as-a-function.chapter.md b/doc/using/as-a-function.chapter.md
> @@ -0,0 +1,147 @@
> +# Nixpkgs as a Function {#sec-nixpkgs-function}
> +
> +Depending on how you use Nixpkgs, you may interact with it as a [Nix function](https://nix.dev/manual/nix/2.23/language/constructs.html#functions).

Is it intended that this manual link directly targets a version whilst all others in this document target `latest`? That kind of looks like being unintentional on first view.
