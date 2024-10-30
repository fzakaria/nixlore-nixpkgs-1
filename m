From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidel: fix for darwin
Date: Wed, 30 Oct 2024 23:46:04 +0000
Message-ID: <352488.r2406646582@nixpkgs.nixlore.dev>
In-Reply-To: <352488@nixpkgs.nixlore.dev>
References: <352488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352488#pullrequestreview-2406646582
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

built on aarch64-darwin and ran
```
./result/bin/xidel -s https://archive.mozilla.org/pub/thunderbird/releases/ --extract //a
```
which now works

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
