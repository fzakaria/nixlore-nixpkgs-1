From: "DavSanchez" <DavSanchez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kontroll: init at 1.0.1
Date: Wed, 31 Jul 2024 23:55:16 +0000
Message-ID: <330295.rc1699223115@nixpkgs.nixlore.dev>
In-Reply-To: <330295.rc1698449084@nixpkgs.nixlore.dev>
References: <330295@nixpkgs.nixlore.dev> <330295.rc1698449084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330295#discussion_r1699223115
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kontroll/package.nix b/pkgs/by-name/ko/kontroll/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Kontroll demonstates how to control the Keymapp API, making it easy to control your ZSA keyboard from the command line and scripts";
> +    homepage = "https://github.com/zsa/kontroll";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ davsanchez ];
> +    mainProgram = "kontroll";
> +  };

Thanks! Applied.
