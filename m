From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: allow phpOptions to contain ints
Date: Sun, 10 Dec 2023 11:49:45 +0000
Message-ID: <272919.r1774018960@nixpkgs.nixlore.dev>
In-Reply-To: <272919@nixpkgs.nixlore.dev>
References: <272919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272919#pullrequestreview-1774018960
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Since `mkKeyValue` doesn't do special quoting (i.e. `"1"` and `1` from Nix are rendered as the same) this seems OK to me :+1:

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
