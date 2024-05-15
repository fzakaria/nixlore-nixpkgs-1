From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] izrss: init at 0.0.5
Date: Wed, 15 May 2024 11:41:57 +0000
Message-ID: <311889.rc1601478009@nixpkgs.nixlore.dev>
In-Reply-To: <311889.rc1601412448@nixpkgs.nixlore.dev>
References: <311889@nixpkgs.nixlore.dev> <311889.rc1601412448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311889#discussion_r1601478009
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iz/izrss/package.nix b/pkgs/by-name/iz/izrss/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  vendorHash = "sha256-gH5AFroreBD0tQmT99Bmo2pAdPkiPWUNGsmKX4p3/JA=";
> +
> +  meta = with lib; {
> +    description = "An RSS feed reader for the terminal written in Go";
> +    homepage = "https://github.com/isabelroses/izrss";
> +    license = licenses.agpl3Plus;

Oh I missed that!

EDIT: Fixed!
