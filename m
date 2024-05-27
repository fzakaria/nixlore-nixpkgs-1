From: "pmorch" <pmorch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clash between awscli2 and ansible
Date: Mon, 27 May 2024 08:00:42 +0000
Message-ID: <284753.c2132881157@nixpkgs.nixlore.dev>
In-Reply-To: <284753@nixpkgs.nixlore.dev>
References: <284753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284753#issuecomment-2132881157
X-GitHub-Login: pmorch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another workaround is to use `nix shell` instead of `nix-shell`. This works:

```
$ nix shell nixpkgs#ansible nixpkgs#awscli2 -c aws  --version
aws-cli/2.15.43 Python/3.11.9 Linux/6.1.87 source/x86_64.nixos.23 prompt/off
```
