From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ravedude: ensure avrdude is in the PATH
Date: Wed, 16 Oct 2024 19:08:08 +0000
Message-ID: <270209.r2373438973@nixpkgs.nixlore.dev>
In-Reply-To: <270209@nixpkgs.nixlore.dev>
References: <270209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270209#pullrequestreview-2373438973
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, tested in NixOS and can confirm that `ravedude` was trying to find a non-existing `avrdude`. With this patch it works.

Reviewed-by: Erethon <Erethon@users.noreply.github.com>
