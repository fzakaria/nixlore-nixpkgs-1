From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backgroundremover: init at 0.2.6
Date: Thu, 28 Dec 2023 23:05:39 +0000
Message-ID: <277394.rc1437914830@nixpkgs.nixlore.dev>
In-Reply-To: <277394.rc1437911143@nixpkgs.nixlore.dev>
References: <277394@nixpkgs.nixlore.dev> <277394.rc1437911143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277394#discussion_r1437914830
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backgroundremover/default.nix b/pkgs/development/python-modules/backgroundremover/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    mainProgram = "backgroundremover";
> +    description = "Command line tool to remove background from image and video, made by nadermx to power";
> +    platforms = platforms.all;

`platforms` I guess not, but I started from that PR I mentioned
