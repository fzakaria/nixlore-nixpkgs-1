From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sendgmail: init at 0-unstable-2025-03-06
Date: Mon, 07 Apr 2025 00:25:49 +0000
Message-ID: <396640.rc2030319415@nixpkgs.nixlore.dev>
In-Reply-To: <396640.patch.77edb1333a0e@nixpkgs.nixlore.dev>
References: <396640@nixpkgs.nixlore.dev> <396640.patch.77edb1333a0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396640#discussion_r2030319415
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sendgmail/package.nix b/pkgs/by-name/se/sendgmail/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src =
> +    fetchFromGitHub {
> +      owner = "google";
> +      repo = "gmail-oauth2-tools";
> +      rev = "85c6b4f07e637683cc5e0ec6a66ce8e4397a4b18";
> +      hash = "sha256-bzbTU9SA4dJKtQVkqESvV5o3l3MY4Uy7HDqo7jI3dhM=";
> +    }
> +    + "/go/sendgmail";

you could probably just use sourceRoot here instead
