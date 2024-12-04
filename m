From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 010editor: init at 15.0.1
Date: Wed, 04 Dec 2024 21:14:38 +0000
Message-ID: <331313.rc1870288270@nixpkgs.nixlore.dev>
In-Reply-To: <331313.rc1764596075@nixpkgs.nixlore.dev>
References: <331313@nixpkgs.nixlore.dev> <331313.rc1764596075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331313#discussion_r1870288270
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_0/_010editor/package.nix b/pkgs/by-name/_0/_010editor/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +      "text/x-c++hdr"
> +      "text/x-c++src"
> +      "text/xml"
> +    ];
> +  };
> +
> +  meta = {
> +    description = "Professional text and hex editor";

I would probably leave it at “A hex and text editor” TBH, but I won't nitpick much about it.  FWIW, the tagline on their website is currently:

> The world's best hex editor and an outstanding text editor

... but I'd be leery of listing “world's best” in a nixpkgs description, as users may perceive that as an endorsement on the part of the nixpkgs community  :sweat_smile:
