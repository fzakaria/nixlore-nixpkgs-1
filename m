From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dps8m: init at 3.0.1
Date: Tue, 31 Oct 2023 08:15:39 +0000
Message-ID: <264416.rc1377200488@nixpkgs.nixlore.dev>
In-Reply-To: <264416.rc1376864690@nixpkgs.nixlore.dev>
References: <264416@nixpkgs.nixlore.dev> <264416.rc1376864690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264416#discussion_r1377200488
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -595,6 +595,11 @@ in mkLicense lset) ({
>      url = "https://old.calculate-linux.org/packages/licenses/iASL";
>    };
>  
> +  icu = {
> +    spdxId = "ICU";
> +    fullName = "ICU";
> +  };

I disagree, since it's a license that isn't specific to this project. (In fact the only reason it doesn't seem to be used for icu itself is that icu isn't marked with a license D:)
