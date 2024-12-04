From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handheld-daemon: 3.6.1 -> 3.7.0
Date: Wed, 04 Dec 2024 14:33:54 +0000
Message-ID: <361364.c2517614361@nixpkgs.nixlore.dev>
In-Reply-To: <361364@nixpkgs.nixlore.dev>
References: <361364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361364#issuecomment-2517614361
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should still patch (or wrap) these occurrences of subprocess.run: https://github.com/search?q=repo%3Ahhd-dev%2Fhhd%20subprocess&type=code
