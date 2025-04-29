From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.kdenlive: add rnnoise-plugin
Date: Tue, 29 Apr 2025 13:27:27 +0000
Message-ID: <402815.rc2066413117@nixpkgs.nixlore.dev>
In-Reply-To: <402815.rc2066286443@nixpkgs.nixlore.dev>
References: <402815@nixpkgs.nixlore.dev> <402815.rc2066286443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402815#discussion_r2066413117
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
> @@ -14,6 +15,8 @@
>    libv4l,
>    open-timeline-io,
>    frei0r,
> +  rnnoise-plugin,
> +  enablePlugins ? true,

That's probably the question.

Personally I'd be happier if `kdenlive` just comes with a reasonable set of working plugins, but maybe there's also users who would want to customize their installation like that.

I don't really want to build something just for hypothetical people, so feedback in either direction is appreciated.
