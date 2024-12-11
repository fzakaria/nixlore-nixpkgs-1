From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl: move to hyper backend
Date: Wed, 11 Dec 2024 10:52:38 +0000
Message-ID: <357409.c2535512723@nixpkgs.nixlore.dev>
In-Reply-To: <357409@nixpkgs.nixlore.dev>
References: <357409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357409#issuecomment-2535512723
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could gcc-rs make it easier to introduce Rust in the bootstrap? Though no idea if it's far enough along for building Hyper.

There don't currently seem to be any other incentives to add Rust to the bootstrap, looks like? Can't really find anything with a quick search, but perhaps more incentives make the effort more worthwhile.

(Random thoughts)
