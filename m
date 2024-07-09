From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: export _logHook for sub-shell
Date: Tue, 09 Jul 2024 14:04:29 +0000
Message-ID: <325840.r2166430605@nixpkgs.nixlore.dev>
In-Reply-To: <325840@nixpkgs.nixlore.dev>
References: <325840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325840#pullrequestreview-2166430605
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built on x86_64-linux, confirmed broken without and fixed with this patch. Seems to have been broken by 7acc35660635c5fb4dadb50383ab1e3457cc3f0f. Thanks!

Reviewed-by: amarshall <amarshall@users.noreply.github.com>
