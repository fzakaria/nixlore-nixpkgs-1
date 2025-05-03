From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: merkuro: Contact system tray item is broken
Date: Sat, 03 May 2025 22:31:08 +0000
Message-ID: <403952.c2848837559@nixpkgs.nixlore.dev>
In-Reply-To: <403952@nixpkgs.nixlore.dev>
References: <403952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403952#issuecomment-2848837559
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah right, kcontacts is a library so while I think kontact does depend on it (?) it still wouldn't be exposed globally and as such merkuro wouldn't see it or something.
