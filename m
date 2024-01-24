From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Wed, 24 Jan 2024 18:48:26 +0000
Message-ID: <275195.rc1465401341@nixpkgs.nixlore.dev>
In-Reply-To: <275195.patch.1642ca6fc6f0@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.patch.1642ca6fc6f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1465401341
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensordict/default.nix b/pkgs/development/python-modules/tensordict/default.nix

Ofborg on darwin:

```

       > AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
       For full logs, run 'nix log /nix/store/cm53a358asw236mh2bpdd0faczv35cfw-python3.11-tensordict-0.2.1.drv'.
```
