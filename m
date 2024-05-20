From: "jonochang" <jonochang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stackql: init at 0.5.643
Date: Mon, 20 May 2024 12:14:49 +0000
Message-ID: <312426.rc1606702771@nixpkgs.nixlore.dev>
In-Reply-To: <312426.rc1604833628@nixpkgs.nixlore.dev>
References: <312426@nixpkgs.nixlore.dev> <312426.rc1604833628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312426#discussion_r1606702771
X-GitHub-Login: jonochang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stackql/package.nix b/pkgs/by-name/st/stackql/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/stackql/stackql";
> +    description = "Deploy, manage and query cloud resources and interact with APIs using SQL";
> +    mainProgram = "stackql";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ jonochang ];
> +  };

updated to use your suggestion.
