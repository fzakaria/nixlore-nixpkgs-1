From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: add mdDoc back in to provide proper warning; set explicit timeline for removal
Date: Mon, 15 Apr 2024 15:36:23 +0000
Message-ID: <304277.r2001444897@nixpkgs.nixlore.dev>
In-Reply-To: <304277@nixpkgs.nixlore.dev>
References: <304277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304277#pullrequestreview-2001444897
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this is directionally the right way to deprecate a symbol from `lib`. There's a whole file of these in `lib/deprecated.nix`. I wonder how to make this one not just be a one-off.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
