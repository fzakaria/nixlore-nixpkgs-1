From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skytemple: disable new version check
Date: Sun, 05 Oct 2025 10:05:37 +0000
Message-ID: <398542.c3368916577@nixpkgs.nixlore.dev>
In-Reply-To: <398542@nixpkgs.nixlore.dev>
References: <398542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398542#issuecomment-3368916577
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me. I tried (on master), and it didn’t crashed. (I however noticed a few more issue, namely, using a webkitgtk that depend on the unsecure libsoup2 and the sprite collab browser not working)
