From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: fix runtime dependencies
Date: Mon, 19 Aug 2024 06:38:14 +0000
Message-ID: <334633.r2244717829@nixpkgs.nixlore.dev>
In-Reply-To: <334633@nixpkgs.nixlore.dev>
References: <334633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334633#pullrequestreview-2244717829
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that the `postFixup` is removed, the `makeBinaryWrapper` dependency is not needed anymore :+1:
