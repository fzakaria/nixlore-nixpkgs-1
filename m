From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcld: init at 0.40.0
Date: Wed, 07 May 2025 17:32:25 +0000
Message-ID: <404991.rc2078139103@nixpkgs.nixlore.dev>
In-Reply-To: <404991.patch.6212420849ef@nixpkgs.nixlore.dev>
References: <404991@nixpkgs.nixlore.dev> <404991.patch.6212420849ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404991#discussion_r2078139103
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcld/bash_autocomplete b/pkgs/by-name/tc/tcld/bash_autocomplete
> @@ -0,0 +1,33 @@
> +#! /bin/bash
> +# based on https://github.com/urfave/cli/blob/v2.27.6/autocomplete/bash_autocomplete

adapted from how the `sops` package here implements its autocomplete based on the same CLI framework
