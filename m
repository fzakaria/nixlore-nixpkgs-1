From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ragenix: init at 0-unstable-2024-09-19
Date: Wed, 19 Feb 2025 06:41:23 +0000
Message-ID: <383042.rc1961035193@nixpkgs.nixlore.dev>
In-Reply-To: <383042.rc1959641180@nixpkgs.nixlore.dev>
References: <383042@nixpkgs.nixlore.dev> <383042.rc1959641180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383042#discussion_r1961035193
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ragenix/package.nix b/pkgs/by-name/ra/ragenix/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    homepage = "https://github.com/yaxitech/ragenix";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [
> +      aciceri
> +    ];
> +    platforms = platforms.linux ++ platforms.darwin;
> +    mainProgram = "ragenix";
> +  };

Well there are people in that thread who defend the usage in `meta`, honestly I don't have strong opinions, I've simply copied the `meta` attribute from another package I maintain. So do we definitely reached consensus for this? It's not clear to me from that link (I've only skimmed it). Should I fix this in all the packages I maintain?


[This](https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2016454242) is the only valid reason I found for avoiding `with` in `meta`.

Then I'm applying this change.
