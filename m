From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.hardhat-nvim: add dependencies
Date: Mon, 18 Mar 2024 12:45:08 +0000
Message-ID: <296902.c2003815399@nixpkgs.nixlore.dev>
In-Reply-To: <296902@nixpkgs.nixlore.dev>
References: <296902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296902#issuecomment-2003815399
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to add some checks  ? e.g.
```
    doInstallCheck = true;
    nvimRequireCheck = "hardhat";  # will start nvim with require'hardhat'
```
