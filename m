From: "mihaimaruseac" <mihaimaruseac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.magika: init at 0.5.0
Date: Tue, 12 Mar 2024 13:17:08 +0000
Message-ID: <291462.c1991631646@nixpkgs.nixlore.dev>
In-Reply-To: <291462@nixpkgs.nixlore.dev>
References: <291462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291462#issuecomment-1991631646
X-GitHub-Login: mihaimaruseac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the `toPythonApplication` call and checked that I can build it again locally:

```bash
[nixpkgs] λ nix-build -A python3Packages.magika
/nix/store/hgmxpa5zv6x8fynca0pk3xsfqmbpy2nk-python3.11-magika-0.5.0
[nixpkgs] λ result/bin/magika CONTRIBUTING.md 
2024-03-12 06:15:38.094210972 [W:onnxruntime:Default, onnxruntime_pybind_state.cc:1983 CreateInferencePybindStateModule] Init provider bridge failed.
CONTRIBUTING.md: Markdown document (text)
```
