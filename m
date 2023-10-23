From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init at 1.3.0
Date: Mon, 23 Oct 2023 11:03:35 +0000
Message-ID: <261103.c1774949720@nixpkgs.nixlore.dev>
In-Reply-To: <261103@nixpkgs.nixlore.dev>
References: <261103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261103#issuecomment-1774949720
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ProminentRetail Does it really need cargo to build? I ask because I'm managing rust/cargo separately with rust-overlay

I don't think it strictly does; I've included `cargo` and `nodejs` because they're mentioned as a prerequisite on the LunarVim site. However, it might be a better idea to leave them out by default.
