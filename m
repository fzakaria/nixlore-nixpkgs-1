From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.6.4
Date: Mon, 03 Jun 2024 16:30:51 +0000
Message-ID: <316647.rc1624749138@nixpkgs.nixlore.dev>
In-Reply-To: <316647.patch.d5e6d0c0fb7f@nixpkgs.nixlore.dev>
References: <316647@nixpkgs.nixlore.dev> <316647.patch.d5e6d0c0fb7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316647#discussion_r1624749138
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protege/package.nix b/pkgs/by-name/pr/protege/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +  pname = "protege";
> +  version = "5.6.4";
> +
> +  meta = {
> +    homepage = "https://protege.stanford.edu/";
> +    downloadPage = "https://protege.stanford.edu/software.php#desktop-protege";
> +    description = "A free and open-source OWL 2 ontology editor";

It might be a bit more readable to define only this `description` attribute in the `let .. in` part, so most of the meta will be found where it is always found - at the bottom.
