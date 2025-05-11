From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: update license with custom `Open WebUI` license
Date: Sun, 11 May 2025 16:51:38 +0000
Message-ID: <406125.rc2083572021@nixpkgs.nixlore.dev>
In-Reply-To: <406125.rc2083513805@nixpkgs.nixlore.dev>
References: <406125@nixpkgs.nixlore.dev> <406125.rc2083513805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406125#discussion_r2083572021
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

Yes. The page is wrong (and looks LLM-generated). Further down the page it slips up and [contradicts itself](https://docs.openwebui.com/license/#6-does-this-mean-open-webui-is-no-longer-open-source).
