From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sillytavern: init at 1.13.0
Date: Mon, 26 May 2025 07:13:17 +0000
Message-ID: <370468.c2908787633@nixpkgs.nixlore.dev>
In-Reply-To: <370468@nixpkgs.nixlore.dev>
References: <370468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370468#issuecomment-2908787633
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now you should be able to run sillytavern by:

```bash
nix build .#sillytavern
mkdir -p test/data
cp ./result/app/sillytavern/config.yaml $PWD/test/config.yaml
chmod +w $PWD/test/config.yaml
./result/bin/sillytavern --dataRoot=$PWD/test/data --configPath=$PWD/test/config.yaml
```
