From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go-chromecast: fix build by using `buildGo122Module`
Date: Sat, 02 Nov 2024 11:47:20 +0000
Message-ID: <353037.rc1826554236@nixpkgs.nixlore.dev>
In-Reply-To: <353037.rc1826552769@nixpkgs.nixlore.dev>
References: <353037@nixpkgs.nixlore.dev> <353037.rc1826552769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353037#discussion_r1826554236
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-chromecast/package.nix b/pkgs/by-name/go/go-chromecast/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +      --zsh <($out/bin/go-chromecast completion zsh)
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/vishen/go-chromecast";
> +    description = "CLI for Google Chromecast, Home devices and Cast Groups";
> +    license = lib.licenses.asl20;
> +    maintainers = [ ];

Do you think better a maintainer without hardware to test than no maintainer at all?

Then, sure why not :smile:
