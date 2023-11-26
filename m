From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add syntax highlighting to code blocks
Date: Sun, 26 Nov 2023 19:29:37 +0000
Message-ID: <270224.rc1405464370@nixpkgs.nixlore.dev>
In-Reply-To: <270224.patch.5a64fb279993@nixpkgs.nixlore.dev>
References: <270224@nixpkgs.nixlore.dev> <270224.patch.5a64fb279993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270224#discussion_r1405464370
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.md b/nixos/modules/security/acme/default.md
> @@ -340,7 +340,7 @@ to be regenerated. In this scenario lego will produce the error `JWS verificatio
>  The solution is to simply delete the associated accounts file and
>  re-run the affected service(s).
>  
> -```

this one is shell though
