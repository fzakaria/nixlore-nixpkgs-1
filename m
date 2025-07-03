From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libreswan
Date: Thu, 03 Jul 2025 22:22:46 +0000
Message-ID: <422187.c3033835515@nixpkgs.nixlore.dev>
In-Reply-To: <422187@nixpkgs.nixlore.dev>
References: <422187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422187#issuecomment-3033835515
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems it's due to some change in the docs build inputs, maybe libxml? I'll have to bisect because there's a billion commits in that staging merge.
