From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-ls: 0.48.0 -> 0.51.0
Date: Mon, 29 Jan 2024 09:54:54 +0000
Message-ID: <279591.rc1469340881@nixpkgs.nixlore.dev>
In-Reply-To: <279591.patch.a44fef7dee72@nixpkgs.nixlore.dev>
References: <279591@nixpkgs.nixlore.dev> <279591.patch.a44fef7dee72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279591#discussion_r1469340881
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/erlang-ls/default.nix b/pkgs/development/beam-modules/erlang-ls/default.nix
> @@ -24,7 +24,7 @@ rebar3Relx {
>    inherit version;
>    src = fetchFromGitHub {
>      inherit owner repo;
> -    sha256 = "sha256-QwsN/P2FBuhIS/vRlrdvokQS6G77kkZ2Rg5rwNc36Jg=";
> +    sha256 = "sha256-Po92WfmHqhwmeFPGM1DSgvCWAMBbI0waBGkJu6JgTxc=";

```suggestion
    hash = "sha256-Po92WfmHqhwmeFPGM1DSgvCWAMBbI0waBGkJu6JgTxc=";
```
