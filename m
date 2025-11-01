From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jack-link: init at 0.2.4
Date: Sat, 01 Nov 2025 15:29:20 +0000
Message-ID: <423607.rc2483766863@nixpkgs.nixlore.dev>
In-Reply-To: <423607.rc2483762744@nixpkgs.nixlore.dev>
References: <423607@nixpkgs.nixlore.dev> <423607.rc2483762744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423607#discussion_r2483766863
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jack-link/package.nix b/pkgs/by-name/ja/jack-link/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    libjack2
> +  ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = {
> +    homepage = "https://github.com/rncbc/jack_link";
> +    description = "jack_link bridges JACK transport with Ableton Link.";

Thanks for the review, all done!
