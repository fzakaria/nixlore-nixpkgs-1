From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: update license with custom `Open WebUI` license
Date: Sun, 11 May 2025 12:40:29 +0000
Message-ID: <406125.rc2083513805@nixpkgs.nixlore.dev>
In-Reply-To: <406125@nixpkgs.nixlore.dev>
References: <406125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406125#discussion_r2083513805
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -1078,6 +1078,11 @@ lib.mapAttrs mkLicense (
>        fullName = "Open Market License";
>      };
>  
> +    open-webui = {
> +      fullName = "Open WebUI";
> +      url = "https://github.com/open-webui/open-webui/blob/main/LICENSE";
> +    };

This is not a free licence and must not be marked as such. We should also preferably use a stable URL, in case they [change it again](https://github.com/open-webui/open-webui/commit/9c0576149067424819e756424a843770180222bc). (We should probably append “License” to the name too.)
