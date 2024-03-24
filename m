From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: fix blasSupport
Date: Sun, 24 Mar 2024 14:34:32 +0000
Message-ID: <298567.rc1536831072@nixpkgs.nixlore.dev>
In-Reply-To: <298567.rc1536826161@nixpkgs.nixlore.dev>
References: <298567@nixpkgs.nixlore.dev> <298567.rc1536826161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298567#discussion_r1536831072
X-GitHub-Login: ck3d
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

1. I packaged local-ai, which depends on llama-cpp.
2. I saw breaking changes in the past, so I wanted to help.

Never mind, I removed myself from this list.
