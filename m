From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katawa-shoujo-re-engineered: init at 1.4.4
Date: Fri, 19 Apr 2024 04:24:45 +0000
Message-ID: <297572.r2010504669@nixpkgs.nixlore.dev>
In-Reply-To: <297572@nixpkgs.nixlore.dev>
References: <297572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297572#pullrequestreview-2010504669
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, 2 minor things:

1. Move the creation of the desktop items before the meta attribute.
2. Use `makeBinaryWrapper` in place of `makeWrapper`

Reviewed-by: drupol <drupol@users.noreply.github.com>
