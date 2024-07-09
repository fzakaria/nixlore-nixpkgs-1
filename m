From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.30.5 -> 1.31.0
Date: Tue, 09 Jul 2024 13:29:08 +0000
Message-ID: <325711.r2165441208@nixpkgs.nixlore.dev>
In-Reply-To: <325711@nixpkgs.nixlore.dev>
References: <325711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325711#pullrequestreview-2165441208
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The backup test fails. Is
```
cp: cannot copy a directory, '/var/lib/vaultwarden/backups', into itself, '/var/lib/vaultwarden/backups/backups'
```
expected? It also occurs when I run the test on master but the test doesn't fail.
cc @Scrumplex @caffineehacker
