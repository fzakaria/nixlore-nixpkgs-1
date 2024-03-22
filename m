From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgterm: init at 1.7b2
Date: Fri, 22 Mar 2024 21:21:49 +0000
Message-ID: <298167.rc1536236516@nixpkgs.nixlore.dev>
In-Reply-To: <298167@nixpkgs.nixlore.dev>
References: <298167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298167#discussion_r1536236516
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -387,6 +387,11 @@ in mkLicense lset) ({
>      fullName  = "CeCILL-C Free Software License Agreement";
>    };
>  
> +  cgterm = {

Maybe this should just be inlined, since it's specific to this one program?
