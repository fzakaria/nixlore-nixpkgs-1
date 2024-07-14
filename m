From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freej2me: init at 0-unstable-2024-02-16
Date: Sun, 14 Jul 2024 14:58:54 +0000
Message-ID: <326677.rc1677151927@nixpkgs.nixlore.dev>
In-Reply-To: <326677@nixpkgs.nixlore.dev>
References: <326677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326677#discussion_r1677151927
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -969,6 +969,12 @@ in mkLicense lset) ({
>      redistributable = true;
>    };
>  
> +  objectweb-asm = {
> +    fullName = "ObjectWeb ASM License";
> +    url = "https://asm.ow2.io/license.html";

This is just 3-Clause BSD.
