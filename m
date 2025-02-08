From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Improve COSMIC support on NixOS
Date: Sat, 08 Feb 2025 07:58:17 +0000
Message-ID: <369113.c2644670907@nixpkgs.nixlore.dev>
In-Reply-To: <369113@nixpkgs.nixlore.dev>
References: <369113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369113#issuecomment-2644670907
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Individual PRs for each package is probably the best way to go. This will also encourage making your own changes as you go (e.g. changing `ref` to `tag`, using the new cargo fetcher, etc...) and will help avoid you making incorrect changes like removing my patch.
