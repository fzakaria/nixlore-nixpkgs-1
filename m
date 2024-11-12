From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gollama: init at 1.27.17
Date: Tue, 12 Nov 2024 12:21:59 +0000
Message-ID: <355405.rc1838009921@nixpkgs.nixlore.dev>
In-Reply-To: <355405.patch.33aec5e694ae@nixpkgs.nixlore.dev>
References: <355405@nixpkgs.nixlore.dev> <355405.patch.33aec5e694ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355405#discussion_r1838009921
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gollama/package.nix b/pkgs/by-name/go/gollama/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  vendorHash = "sha256-MbadjPW9Oq3lRVa+Qcq4GXaZnBL0n6qLh5I2hJ0XhaY=";
> +
> +  doCheck = false;
> +
> +  ldFlags = [
> +    "-s"
> +    "-w"

Do we have to override version? https://github.com/sammcj/gollama/blob/v1.27.17/main.go#L91
