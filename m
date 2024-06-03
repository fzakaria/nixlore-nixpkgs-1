From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.6.4
Date: Mon, 03 Jun 2024 22:47:37 +0000
Message-ID: <316647.rc1625135787@nixpkgs.nixlore.dev>
In-Reply-To: <316647.rc1624866929@nixpkgs.nixlore.dev>
References: <316647@nixpkgs.nixlore.dev> <316647.rc1624866929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316647#discussion_r1625135787
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protege/package.nix b/pkgs/by-name/pr/protege/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  ];
> +
> +  meta = {
> +    homepage = "https://protege.stanford.edu/";
> +    downloadPage = "https://protege.stanford.edu/software.php#desktop-protege";
> +    description = "A free and open-source OWL 2 ontology editor";
> +    longDescription = ''
> +      Protégé Desktop is a feature rich ontology editing environment with full support for the OWL 2 Web Ontology Language, and direct in-memory connections to description logic reasoners.

I didn't because it did not occur to me that this is interpreted as a marked-up string, and not a plain verbatim string where line breaks are represented faithfully in the rendered long description.

I'll do it immediately.
