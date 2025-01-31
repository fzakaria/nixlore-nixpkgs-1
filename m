From: "abueide" <abueide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3drive: init at 1.11.2
Date: Fri, 31 Jan 2025 19:44:53 +0000
Message-ID: <376825.rc1937865493@nixpkgs.nixlore.dev>
In-Reply-To: <376825.rc1931879852@nixpkgs.nixlore.dev>
References: <376825@nixpkgs.nixlore.dev> <376825.rc1931879852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376825#discussion_r1937865493
X-GitHub-Login: abueide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -1134,6 +1134,12 @@ lib.mapAttrs mkLicense ({
>      fullName = "Ruby License";
>    };
>  
> +  s3drive = {
> +    spdxId = "S3Drive";
> +    fullName = "S3Drive License";
> +    url = "https://s3drive.app/terms";
> +  };

I wasn't sure what the protocol was for nonfree licenses - I like that suggestion, will go ahead and update.
