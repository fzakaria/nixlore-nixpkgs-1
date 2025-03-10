From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: change shared_preload_libraries to list only type to allow merging
Date: Mon, 10 Mar 2025 17:12:53 +0000
Message-ID: <386804.c2711288922@nixpkgs.nixlore.dev>
In-Reply-To: <386804@nixpkgs.nixlore.dev>
References: <386804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386804#issuecomment-2711288922
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 it seems like using a mergeable type on the right-hand side of coercedTo is sufficient: #388754
