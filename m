From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 1.27.2 -> 1.27.4
Date: Thu, 14 Mar 2024 14:01:42 +0000
Message-ID: <293427.c1997532058@nixpkgs.nixlore.dev>
In-Reply-To: <293427@nixpkgs.nixlore.dev>
References: <293427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293427#issuecomment-1997532058
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting.

Looks like the [passthru tests for aarch64-darwin](https://github.com/NixOS/nixpkgs/pull/278822/checks?check_run_id=20203615594) passed on the [most recent update](https://github.com/NixOS/nixpkgs/pull/278822/files), and nothing but the source / hash has changed in the derivation since then.
