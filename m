From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: fix blasSupport
Date: Mon, 25 Mar 2024 15:18:36 +0000
Message-ID: <298567.rc1537772711@nixpkgs.nixlore.dev>
In-Reply-To: <298567.rc1536826161@nixpkgs.nixlore.dev>
References: <298567@nixpkgs.nixlore.dev> <298567.rc1536826161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298567#discussion_r1537772711
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -150,7 +153,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>      homepage = "https://github.com/ggerganov/llama.cpp/";
>      license = licenses.mit;
>      mainProgram = "llama";
> -    maintainers = with maintainers; [ dit7ya elohmeier philiptaron ];
> +    maintainers = with maintainers; [ dit7ya elohmeier philiptaron ck3d ];

> IMHO, having new maintainers is fine.

I agree.
