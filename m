From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.6.4
Date: Sun, 02 Jun 2024 12:53:16 +0000
Message-ID: <316647.rc1623408459@nixpkgs.nixlore.dev>
In-Reply-To: <316647.rc1623396812@nixpkgs.nixlore.dev>
References: <316647@nixpkgs.nixlore.dev> <316647.rc1623396812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316647#discussion_r1623408459
X-GitHub-Login: nessdoor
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

I wanted to be explicit about the fact that having this package work only on Linux is a deliberate choice, as I wrote on the PR. Should I add a comment about it over the `platforms` line, as a reminder that this is not a technical limitation?
