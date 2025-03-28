From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2025-01-25 -> nightly-2025-03-28
Date: Fri, 28 Mar 2025 15:07:57 +0000
Message-ID: <384323.rc2018856322@nixpkgs.nixlore.dev>
In-Reply-To: <384323.rc2018830022@nixpkgs.nixlore.dev>
References: <384323@nixpkgs.nixlore.dev> <384323.rc2018830022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384323#discussion_r2018856322
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
> @@ -1,102 +1,77 @@
> [...]
> -  glib,
>    libxkbcommon,
>    openh264,
> -  darwin,
> +  writeShellApplication,
> +  curl,
> +  jq,
> +  nix-update,

That won't be strictly necessary for me personally,  A lot of unneeded nearly years old inputs were removed and a new ones were added in and this PR accumulated a wide set of changes, some urgent some not so urgent. 

Diffs going forward will be much simpler though because of this.
