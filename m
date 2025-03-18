From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-grip: init at 0.5.6
Date: Tue, 18 Mar 2025 14:27:07 +0000
Message-ID: <390893.rc2001187257@nixpkgs.nixlore.dev>
In-Reply-To: <390893.patch.01cee7e80ec9@nixpkgs.nixlore.dev>
References: <390893@nixpkgs.nixlore.dev> <390893.patch.01cee7e80ec9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390893#discussion_r2001187257
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-grip/package.nix b/pkgs/by-name/go/go-grip/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +buildGoModule rec {
> +  pname = "go-grip";
> +  version = "0.5.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "chrishrb";
> +    repo = "go-grip";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
