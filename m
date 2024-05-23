From: "cjshearer" <cjshearer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ideamaker: init at 4.3.3
Date: Thu, 23 May 2024 19:30:14 +0000
Message-ID: <309130.rc1612205924@nixpkgs.nixlore.dev>
In-Reply-To: <309130.rc1611694806@nixpkgs.nixlore.dev>
References: <309130@nixpkgs.nixlore.dev> <309130.rc1611694806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309130#discussion_r1612205924
X-GitHub-Login: cjshearer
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

I should only need the libs. Let me know if my usage of `lib.getLib curl_7_47_0` achieves this
