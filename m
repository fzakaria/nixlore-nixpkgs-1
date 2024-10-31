From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkeditor: init at 1.4.1
Date: Thu, 31 Oct 2024 19:46:28 +0000
Message-ID: <349470.rc1825084534@nixpkgs.nixlore.dev>
In-Reply-To: <349470.patch.f57456493ff7@nixpkgs.nixlore.dev>
References: <349470@nixpkgs.nixlore.dev> <349470.patch.f57456493ff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349470#discussion_r1825084534
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apkeditor/smali/default.nix b/pkgs/by-name/ap/apkeditor/smali/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +      owner = "REAndroid";
> +      repo = "smali-lib";
> +      # No tagged releases, and
> +      # it is hard to determine the actual commit that APKEditor is intended to use,
> +      # so I think we should use the latest commit that doesn't break compilation or basic functionality.
> +      # Currently this is from a PR that fixes build on Gradle 8
> +      # (master branch can only build on Gradle 6, which as been removed from nixpkgs).
> +      rev = "67d8289df2ffe6a50a2b7e7dcff4bab87f9ad124";

Could that be applied as a patch instead?
