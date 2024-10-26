From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkeditor: init at 1.4.1
Date: Sat, 26 Oct 2024 19:33:47 +0000
Message-ID: <349470.rc1817917375@nixpkgs.nixlore.dev>
In-Reply-To: <349470.patch.f57456493ff7@nixpkgs.nixlore.dev>
References: <349470@nixpkgs.nixlore.dev> <349470.patch.f57456493ff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349470#discussion_r1817917375
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apkeditor/package.nix b/pkgs/by-name/ap/apkeditor/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    in
> +    REAndroidLibrary {
> +      inherit pname version projectName;
> +
> +      # When you need to update **/deps.json for the dependencies (e.g. for smali),
> +      # uncomment the following line and run `nix build apkeditor.smali.mitmCache.updateScript`.
> +
> +      # inherit arsclib smali jcommand;

You could just expose these via `passthru`.
