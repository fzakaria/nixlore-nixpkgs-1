From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.6.4
Date: Mon, 03 Jun 2024 12:15:23 +0000
Message-ID: <316647.rc1624314728@nixpkgs.nixlore.dev>
In-Reply-To: <316647.rc1623396812@nixpkgs.nixlore.dev>
References: <316647@nixpkgs.nixlore.dev> <316647.rc1623396812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316647#discussion_r1624314728
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protege/package.nix b/pkgs/by-name/pr/protege/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    longDescription = ''
> +      Protégé Desktop is a feature rich ontology editing environment with full support for the OWL 2 Web Ontology Language, and direct in-memory connections to description logic reasoners.
> +    '';
> +    maintainers = with maintainers; [ nessdoor ];
> +    license = with licenses; [ bsd2 ];
> +    platforms = platforms.linux;
> +    mainProgram = pname;
> +    sourceProvenance = with sourceTypes; [ fromSource binaryBytecode ];

Yes, it is an extra information interesting to those looking at this package.
