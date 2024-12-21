From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.httpun-ws-lwt: init at 0.2.0
Date: Sat, 21 Dec 2024 21:05:44 +0000
Message-ID: <366950.rc1894687899@nixpkgs.nixlore.dev>
In-Reply-To: <366950.patch.18a8d8b4d8fc@nixpkgs.nixlore.dev>
References: <366950@nixpkgs.nixlore.dev> <366950.patch.18a8d8b4d8fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366950#discussion_r1894687899
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/httpun-ws/lwt.nix b/pkgs/development/ocaml-modules/httpun-ws/lwt.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  doCheck = true;
> +
> +  meta = {
> +    description = "Lwt support for httpun-ws";
> +    license = lib.licenses.bsd3;
> +    homepage = "https://github.com/anmonteiro/httpun-ws";
> +    maintainers = [ lib.maintainers.vbgl ];

Must check with @vbgl if this is fine
