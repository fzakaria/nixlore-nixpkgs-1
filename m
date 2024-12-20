From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-markdown-composer: move out of vim generated
Date: Fri, 20 Dec 2024 07:45:24 +0000
Message-ID: <366721.rc1893584312@nixpkgs.nixlore.dev>
In-Reply-To: <366721.patch.1a6af999371b@nixpkgs.nixlore.dev>
References: <366721@nixpkgs.nixlore.dev> <366721.patch.1a6af999371b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366721#discussion_r1893584312
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-markdown-composer/default.nix b/pkgs/applications/editors/vim/plugins/vim-markdown-composer/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +}:
> +let
> +  version = "0-unstable-2022-06-14";
> +  src = fetchFromGitHub {
> +    owner = "euclio";
> +    repo = "vim-markdown-composer";
> +    rev = "e6f99bc20cfcb277c63041b1f766e6d5940bcc76";
> +    sha256 = "0ljv8cvca8nk91g67mnzip81say04b1wbj9bzcgzy8m6qkz1r2h3";

```suggestion
    hash = "0ljv8cvca8nk91g67mnzip81say04b1wbj9bzcgzy8m6qkz1r2h3";
```
