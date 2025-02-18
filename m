From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ragenix: init at 0-unstable-2024-09-19
Date: Tue, 18 Feb 2025 12:37:40 +0000
Message-ID: <383042.rc1959667955@nixpkgs.nixlore.dev>
In-Reply-To: <383042.rc1959641180@nixpkgs.nixlore.dev>
References: <383042@nixpkgs.nixlore.dev> <383042.rc1959641180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383042#discussion_r1959667955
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

Usually I don't like using `with` because it pollutes the scope but in cases like this (or also when doing `with pkgs; [ ... ]` for instance) I believe it should be fine.
