From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qidi-slicer-bin: init at 1.2.0
Date: Tue, 12 Nov 2024 22:16:51 +0000
Message-ID: <337224.rc1838843054@nixpkgs.nixlore.dev>
In-Reply-To: <337224.rc1836926559@nixpkgs.nixlore.dev>
References: <337224@nixpkgs.nixlore.dev> <337224.rc1836926559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337224#discussion_r1838843054
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qi/qidi-slicer-bin/package.nix b/pkgs/by-name/qi/qidi-slicer-bin/package.nix
> @@ -0,0 +1,44 @@
> +{
> +  appimageTools,
> +  fetchurl,
> +  webkitgtk,

Mea culpa, my branch was so out of date I didn't have that specific name yet. Rebasing solved the issue.
