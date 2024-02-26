From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: pull upstream flake changes
Date: Mon, 26 Feb 2024 22:43:54 +0000
Message-ID: <289513.rc1503405534@nixpkgs.nixlore.dev>
In-Reply-To: <289513.patch.03173009d5d5@nixpkgs.nixlore.dev>
References: <289513@nixpkgs.nixlore.dev> <289513.patch.03173009d5d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289513#discussion_r1503405534
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -146,7 +156,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>      license = licenses.mit;
>      mainProgram = "llama-cpp-main";
>      maintainers = with maintainers; [ dit7ya elohmeier ];

You can add me (and @SomeoneSerge if he accepts 🙇🏻 ).

```suggestion
    maintainers = with maintainers; [ dit7ya elohmeier philiptaron ];
```
