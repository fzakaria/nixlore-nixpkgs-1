From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 4.3.2 -> 4.4.0
Date: Sat, 29 Mar 2025 12:22:34 +0000
Message-ID: <391594.rc2019786543@nixpkgs.nixlore.dev>
In-Reply-To: <391594.rc2019733130@nixpkgs.nixlore.dev>
References: <391594@nixpkgs.nixlore.dev> <391594.rc2019733130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391594#discussion_r2019786543
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencollada-blender/package.nix b/pkgs/by-name/op/opencollada-blender/package.nix
> @@ -0,0 +1,45 @@
> +{

Possible? Yes. But they do feel somewhat fundamentally different because the goal of the fork is not a continuation, but purpose built (“It removes everything (a lot!) that is not actually needed by Blender”). Plus half the attrs in the drv are replaced or removed. But in the end I don’t care too much either way.

Tbh I think that OpenCOLLADA (non-Blender) should probably at least be marked insecure since it vendors outdated, known insecure libs.
