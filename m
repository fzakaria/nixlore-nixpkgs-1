From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ks: init at 0.0.4
Date: Fri, 17 May 2024 09:58:02 +0000
Message-ID: <312401.rc1604678162@nixpkgs.nixlore.dev>
In-Reply-To: <312401@nixpkgs.nixlore.dev>
References: <312401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312401#discussion_r1604678162
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/ks/default.nix b/pkgs/os-specific/darwin/ks/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/loteoo/ks";
> +    description = "Command-line secrets manager powered by macOS keychains";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ivankovnatsky ];
> +    platform = platforms.darwin;
> +  };

#208242
