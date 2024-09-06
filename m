From: "k3yss" <k3yss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: add fhs passthru
Date: Fri, 06 Sep 2024 13:04:22 +0000
Message-ID: <339852.c2334006462@nixpkgs.nixlore.dev>
In-Reply-To: <339852@nixpkgs.nixlore.dev>
References: <339852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339852#issuecomment-2334006462
X-GitHub-Login: k3yss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@niklaskorz @GaetanLepage 

I can't use `rust-analyzer` with this package, I tried these things:
1: Let `zed-editor` install `rust-analyzer` by itself; stuck on retrying
2: Specify the `rust-analyzer` lsp, manually by doing 
```json
  "lsp": {
    "rust-analyzer": {
      "binary": {
        "path": "/nix/store/9yy1qvl2w9pwxdddvf2gmq903fjabqkx-rust-analyzer-2024-03-25/bin/rust-analyzer"
      }
    }
```
The logs can be found [here](https://gist.github.com/k3yss/9e44c25fd8582289b50d0c29e6e14ea9 )


Both of which doesn't seem to work, is there something missing here
