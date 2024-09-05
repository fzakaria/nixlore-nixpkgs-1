From: "ElrohirGT" <ElrohirGT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: aws-sam-cli v1.120
Date: Thu, 05 Sep 2024 17:18:41 +0000
Message-ID: <337137.c2332258554@nixpkgs.nixlore.dev>
In-Reply-To: <337137@nixpkgs.nixlore.dev>
References: <337137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337137#issuecomment-2332258554
X-GitHub-Login: ElrohirGT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.... I still have the same error, I created a branch just so that you can reproduce it yourself!
```bash
nix develop --impure "github:SanitasUVG/Sanitas/test/samcli-build-fail"
```
It's really weird since it works when I try to run:
```bash
nix-shell -p aws-sam-cli
```
And the version that I install above is 1.120:
https://github.com/user-attachments/assets/9e3697ca-a2df-4a22-b2f2-e2d6c5e4179e
