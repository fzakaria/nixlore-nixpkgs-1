From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] task-keeper: init at 0.27.0
Date: Tue, 26 Nov 2024 18:36:37 +0000
Message-ID: <352935.rc1859060777@nixpkgs.nixlore.dev>
In-Reply-To: <352935.patch.f6751bc435bd@nixpkgs.nixlore.dev>
References: <352935@nixpkgs.nixlore.dev> <352935.patch.f6751bc435bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352935#discussion_r1859060777
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/task-keeper/package.nix b/pkgs/by-name/ta/task-keeper/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ];
> +  cargoHash = "sha256-OVDwaMpA2gw0asdQ+yNRKmcmXLs+ddJI/lodewXujro=";
> +
> +  # tests depend on many packages (java, node, python, sbt, ...) - which I'm not currently willing to set up 😅
> +  doCheck = false;
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
See https://github.com/NixOS/nixpkgs/issues/208242
