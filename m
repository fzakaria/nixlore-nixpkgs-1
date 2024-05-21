From: "thomasfire" <thomasfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc: fix executing scripts
Date: Tue, 21 May 2024 06:36:54 +0000
Message-ID: <312495.c2121856341@nixpkgs.nixlore.dev>
In-Reply-To: <312495@nixpkgs.nixlore.dev>
References: <312495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312495#issuecomment-2121856341
X-GitHub-Login: thomasfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`manage_users` and `hedgedoc` work fine from this branch, but `setup`  fails with:
```
CMD_CONFIG_FILE=/home/user/tmp/config.json setup
/nix/store/mwxyi83ja4i94dq0s3cv7ha1k38h4135-hedgedoc-1.9.9/share/hedgedoc/bin/setup: line 13: type: yarn: not found
FATAL: Yarn could not be found.

Run 'corepack enable', then try this script again.
If 'corepack' is not available, try 'npm i -g corepack' first.

For more information, see the installation instructions at
https://yarnpkg.com/getting-started/install
```
