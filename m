From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sirula: 1.0.0 -> unstable-2023-09-02
Date: Sat, 20 Jan 2024 01:19:08 +0000
Message-ID: <281963.rc1460115212@nixpkgs.nixlore.dev>
In-Reply-To: <281963.patch.7d6f8855c9a9@nixpkgs.nixlore.dev>
References: <281963@nixpkgs.nixlore.dev> <281963.patch.7d6f8855c9a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281963#discussion_r1460115212
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/sirula/default.nix b/pkgs/tools/wayland/sirula/default.nix
> @@ -8,18 +9,27 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "DorianRudolph";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-C5mVO10+jD4TDg6R9rVJO6fdDiOD5tT+bEaI53WVdFA=";
> +    rev = "b15efe85ef1fe50849a33e5919d53d05f4f66090";
> +    sha256 = "sha256-S0WbqY49nKaBUMWfgDKZxFLJuk7uFcnTfV8s86V0Zxs=";

Since we're version bumping anyway

```suggestion
    hash = "sha256-S0WbqY49nKaBUMWfgDKZxFLJuk7uFcnTfV8s86V0Zxs=";
```
