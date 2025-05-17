From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: update license with custom `Open WebUI` license
Date: Sat, 17 May 2025 15:43:18 +0000
Message-ID: <406125.rc2094152243@nixpkgs.nixlore.dev>
In-Reply-To: <406125.rc2094089061@nixpkgs.nixlore.dev>
References: <406125@nixpkgs.nixlore.dev> <406125.rc2094089061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406125#discussion_r2094152243
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -1078,6 +1078,14 @@ lib.mapAttrs mkLicense (
> [...]
>  
> +    open-webui = {
> +      fullName = "Open WebUI License";
> +      url = "https://github.com/open-webui/open-webui/blob/0cef844168e97b70de2abee4c076cc30ffec6193/LICENSE";
> +      # Marked non-free due to concerns over the MIT -> modified BSD-3 relicensing process,
> +      # potentially unclear/contradictory statements, and non-standard branding requirements.
> +      free = false;
> +    };

I think it's a good idea! I'll do this asap.
