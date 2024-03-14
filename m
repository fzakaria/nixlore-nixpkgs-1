From: "mjarosie" <mjarosie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add openfga package
Date: Thu, 14 Mar 2024 02:10:11 +0000
Message-ID: <294367.rc1524115411@nixpkgs.nixlore.dev>
In-Reply-To: <294367.rc1518412975@nixpkgs.nixlore.dev>
References: <294367@nixpkgs.nixlore.dev> <294367.rc1518412975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294367#discussion_r1524115411
X-GitHub-Login: mjarosie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfga/package.nix b/pkgs/by-name/op/openfga/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    license = licenses.asl20;
> +    mainProgram = "openfga";
> +    maintainers = with maintainers; [ mjarosie ];
> +  };
> +
> +  buildPhase = ''
> +    go build -o $out/openfga ./cmd/openfga
> +  '';

Removed `buildPhase` completely as @sikmir suggested.
