From: "AdoPi" <AdoPi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] myanon: init at 0.5
Date: Mon, 25 Mar 2024 11:20:19 +0000
Message-ID: <298449.rc1537428767@nixpkgs.nixlore.dev>
In-Reply-To: <298449.rc1536918124@nixpkgs.nixlore.dev>
References: <298449@nixpkgs.nixlore.dev> <298449.rc1536918124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298449#discussion_r1537428767
X-GitHub-Login: AdoPi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/myanon/package.nix b/pkgs/by-name/my/myanon/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildPhase = ''
> +    make
> +  '';
> +  installPhase = ''
> +    make install
> +  '';
> +
> +  meta = with lib; {

Thanks for your review! I'm doing the changes you suggested.
I just don't understand this specific comment, I think I have meta.mainProgram which seems to be defined?
