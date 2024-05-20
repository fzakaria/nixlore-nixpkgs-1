From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bend: init at 0.2.9
Date: Mon, 20 May 2024 01:44:59 +0000
Message-ID: <312972.rc1606159304@nixpkgs.nixlore.dev>
In-Reply-To: <312972.patch.554314fea549@nixpkgs.nixlore.dev>
References: <312972@nixpkgs.nixlore.dev> <312972.patch.554314fea549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312972#discussion_r1606159304
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bend/package.nix b/pkgs/by-name/be/bend/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  meta = with lib; {
> +    description =
> +      "Bend is a massively parallel, high-level programming language.";
> +    homepage = "https://higherorderco.com/";
> +    license = licenses.asl20;
> +    mainProgram = "bend";
> +    maintainers = with maintainers; [ k3yss ];
> +    platforms = platforms.linux;

Upstream does support darwin - is anything holding us back from having it supported here?

If it can't be worked around or fixed, please add a comment explaining the darwin blocker so that it is possible to address it in the future
