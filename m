From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gollama: init at 1.27.17
Date: Tue, 12 Nov 2024 13:50:00 +0000
Message-ID: <355405.rc1838135518@nixpkgs.nixlore.dev>
In-Reply-To: <355405.rc1838009921@nixpkgs.nixlore.dev>
References: <355405@nixpkgs.nixlore.dev> <355405.rc1838009921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355405#discussion_r1838135518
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

If your `versionCheckHook` works locally, I think we can ignore it
