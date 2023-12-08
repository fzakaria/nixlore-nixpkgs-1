From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabby: init at 0.6.0
Date: Fri, 08 Dec 2023 21:36:37 +0000
Message-ID: <272948.rc1421045496@nixpkgs.nixlore.dev>
In-Reply-To: <272948.patch.ff4e032f0a80@nixpkgs.nixlore.dev>
References: <272948@nixpkgs.nixlore.dev> <272948.patch.ff4e032f0a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272948#discussion_r1421045496
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tabby/default.nix b/pkgs/development/tools/tabby/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  buildInputs = [ openssl ];
> +
> +  # Fails with:
> +  # file cannot create directory: /var/empty/local/lib64/cmake/Llama
> +  doCheck = false;
> +
> +  meta = with lib; {

```suggestion
  meta = with lib; {
    homepage = "https://github.com/TabbyML/tabby";
    changelog = "https://github.com/TabbyML/tabby/releases/tag/v${version}";
```
