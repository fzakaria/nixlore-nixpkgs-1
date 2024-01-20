From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsclient-commands: init at unstable-2023-09-22
Date: Sat, 20 Jan 2024 20:22:12 +0000
Message-ID: <276376.rc1460649692@nixpkgs.nixlore.dev>
In-Reply-To: <276376.rc1459564032@nixpkgs.nixlore.dev>
References: <276376@nixpkgs.nixlore.dev> <276376.rc1459564032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276376#discussion_r1460649692
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emacsclient-commands/package.nix b/pkgs/by-name/em/emacsclient-commands/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-OlcB5VqWYdl0wz1y8nmG6Xgdf5IPOUQ31UG1TDxQAis=";
> +  };
> +
> +  vendorHash = "sha256-8oREed2Igz5UvUTDdOFwW5wQQy3H8Xj8epxo6gqnZFA=";
> +
> +  buildInputs = [ gnumake ];
> +
> +  buildPhase = ''

i have added pre and post build hooks, hope this addresses your concern.
