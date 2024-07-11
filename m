From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cassette: init at 0.2.0
Date: Thu, 11 Jul 2024 01:57:41 +0000
Message-ID: <326213.rc1673290624@nixpkgs.nixlore.dev>
In-Reply-To: <326213.patch.c917ea43eb2b@nixpkgs.nixlore.dev>
References: <326213@nixpkgs.nixlore.dev> <326213.patch.c917ea43eb2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326213#discussion_r1673290624
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cassette/package.nix b/pkgs/by-name/ca/cassette/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    gst_all_1.gstreamer
> +    gst_all_1.gst-plugins-base
> +    gst_all_1.gst-plugins-good
> +    gst_all_1.gst-plugins-bad
> +    webkitgtk_6_0
> +    glib-networking
> +  ];
> +

```suggestion

  strictDeps = true;

```
