From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchPkgConfigHook: init
Date: Thu, 17 Apr 2025 19:56:25 +0000
Message-ID: <394610.rc2049557247@nixpkgs.nixlore.dev>
In-Reply-To: <394610.r2776764202@nixpkgs.nixlore.dev>
References: <394610@nixpkgs.nixlore.dev> <394610.r2776764202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394610#discussion_r2049557247
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-pc.py b/pkgs/build-support/setup-hooks/patch-pc.py
> @@ -0,0 +1,52 @@
> +# Replaces dependencies in pc files with their absolute paths

A comment here is nice, but wouldn't a hook like this need a proper documentation entry?
