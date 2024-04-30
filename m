From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radiance: init at 5.4
Date: Tue, 30 Apr 2024 20:47:11 +0000
Message-ID: <307683.rc1585507711@nixpkgs.nixlore.dev>
In-Reply-To: <307683.patch.e9bbad73863d@nixpkgs.nixlore.dev>
References: <307683@nixpkgs.nixlore.dev> <307683.patch.e9bbad73863d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307683#discussion_r1585507711
X-GitHub-Login: afh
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

🤔  I'm wondering whether this change warrants its own commit… I'm leaning towards yes, any arguments against that?
