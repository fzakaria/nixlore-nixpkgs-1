From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ideamaker: init at 4.3.3
Date: Thu, 23 May 2024 13:24:09 +0000
Message-ID: <309130.rc1611694806@nixpkgs.nixlore.dev>
In-Reply-To: <309130@nixpkgs.nixlore.dev>
References: <309130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309130#discussion_r1611694806
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ideamaker/default.nix b/pkgs/applications/misc/ideamaker/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +    autoPatchelfHook
> +    dpkg
> +    shared-mime-info
> +    wrapQtAppsHook
> +  ];
> +
> +  buildInputs = [
> +    finalAttrs.curl_7_47

Do you need the bin, or could you reference `curl_7_47_0.lib` only?
