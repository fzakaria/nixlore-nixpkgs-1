From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.metaphlan: init at 4.1.0
Date: Tue, 14 May 2024 17:39:57 +0000
Message-ID: <311463.rc1600421138@nixpkgs.nixlore.dev>
In-Reply-To: <311463.rc1600345506@nixpkgs.nixlore.dev>
References: <311463@nixpkgs.nixlore.dev> <311463.rc1600345506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311463#discussion_r1600421138
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -925,6 +925,11 @@ in mkLicense lset) ({
>      fullName = "No Limit Public License";
>    };
>  
> +  notCopyrightEligible = {
> +    spdxId = "Not-Copyright-Eligible";

Up to you.
