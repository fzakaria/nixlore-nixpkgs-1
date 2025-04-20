From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitkraken: setup auto-update script
Date: Sun, 20 Apr 2025 00:22:56 +0000
Message-ID: <400203.c2816918730@nixpkgs.nixlore.dev>
In-Reply-To: <400203@nixpkgs.nixlore.dev>
References: <400203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400203#issuecomment-2816918730
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the update script manually by running it:

```
./pkgs/by-name/gi/gitkraken/update.sh
```

…and by running `nix-update`…

```bash
nix-update gitkraken -u
```

…and `nixpkgs-update`:

```bash
nixpkgs-update update 'gitkraken 10.8.0 11.0.0'
```
