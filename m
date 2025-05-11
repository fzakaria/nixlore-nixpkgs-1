From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: update license with custom `Open WebUI` license
Date: Sun, 11 May 2025 16:40:27 +0000
Message-ID: <406125.rc2083569257@nixpkgs.nixlore.dev>
In-Reply-To: <406125.rc2083513805@nixpkgs.nixlore.dev>
References: <406125@nixpkgs.nixlore.dev> <406125.rc2083513805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406125#discussion_r2083569257
X-GitHub-Login: drupol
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

I am a bit confused here. The page https://docs.openwebui.com/license precisely mention that:

> Open WebUI is still free, open source, and permissively licensed.

So, you're advising me to add the attribute `free = false;` but the page I linked there says the opposite.
