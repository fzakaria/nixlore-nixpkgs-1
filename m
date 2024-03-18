From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vala: 0.56.14 -> 0.56.16
Date: Mon, 18 Mar 2024 21:56:09 +0000
Message-ID: <297008.c2005115053@nixpkgs.nixlore.dev>
In-Reply-To: <297008@nixpkgs.nixlore.dev>
References: <297008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297008#issuecomment-2005115053
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already in #291339. `gobject-introspection` is only needed with 0.56, so it probably shouldn't be included unconditionally, not that this would avoid many rebuilds now.

Actually this made me look, we probably can finally drop having multiple versions of vala. `0.48` is at least still supported, but `0.54` is out of support and unused.
