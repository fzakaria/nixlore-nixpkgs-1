From: "JasmineLowen" <JasmineLowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radiance: init at 5.4
Date: Thu, 02 May 2024 13:27:03 +0000
Message-ID: <307683.rc1587636328@nixpkgs.nixlore.dev>
In-Reply-To: <307683.rc1585507711@nixpkgs.nixlore.dev>
References: <307683@nixpkgs.nixlore.dev> <307683.rc1585507711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307683#discussion_r1587636328
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -1060,6 +1060,11 @@ in mkLicense lset) ({
>      url = "https://qwt.sourceforge.io/qwtlicense.html";
>    };
>  
> +  radiance = {
> +    fullName = "The Radiance Software License, Version 2.0";
> +    url = "https://github.com/LBNL-ETA/Radiance/blob/master/License.txt";
> +  };
> +

Thanks for the feedback here! I'd also argue in favour of this. After all I'm not precisely sure about the properties of the license as I'm not good at reading custom licenses and understanding all the little legal details.
