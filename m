From: "kxxt" <kxxt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracexec: Packaging improvements
Date: Fri, 17 May 2024 22:07:51 +0000
Message-ID: <310158.rc1605582323@nixpkgs.nixlore.dev>
In-Reply-To: <310158.rc1594823879@nixpkgs.nixlore.dev>
References: <310158@nixpkgs.nixlore.dev> <310158.rc1594823879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310158#discussion_r1605582323
X-GitHub-Login: kxxt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracexec/package.nix b/pkgs/by-name/tr/tracexec/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  cargoHash = "sha256-Ry7dwaoEAVWl04ug3MI1UX92+ynnnuwA3jfmA/6X+L8=";
> +
> +  meta = with lib; {
> +    platforms = platforms.linux;
> +    description = "A small utility for tracing execve{,at} and pre-exec behavior";
> +    mainProgram = "tracexec";
> +    homepage = "https://github.com/kxxt/tracexec";
> +    license = with licenses; [ gpl2 ];

> @kxxt I think that does not work here, because this field is supposed to be a simple string (or list of strings) to facilitate automatic querying.
> 
> See https://nixos.org/manual/nixpkgs/stable/#var-meta-license
> 
> If there are multiple licenses I should mention in the list, please let me know.
> 
> I added now the copying of the license to `share/` like you do in the AUR.

Thanks for your explanation! LGTM.
