From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 010editor: init at 15.0.1
Date: Wed, 18 Sep 2024 12:38:24 +0000
Message-ID: <331313.rc1764980082@nixpkgs.nixlore.dev>
In-Reply-To: <331313.rc1764596075@nixpkgs.nixlore.dev>
References: <331313@nixpkgs.nixlore.dev> <331313.rc1764596075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331313#discussion_r1764980082
X-GitHub-Login: eljamm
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

Is a "Text and hex editor for professionals" that much different? How can we verify that it's suitable for professionals as well? I'm just describing what the makers of this software are presenting it as.
