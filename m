From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rofi-screenshot: obscure error when $HOME/Pictures/Screenshots does not exist
Date: Wed, 23 Oct 2024 23:19:40 +0000
Message-ID: <341113.c2433760359@nixpkgs.nixlore.dev>
In-Reply-To: <341113@nixpkgs.nixlore.dev>
References: <341113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341113#issuecomment-2433760359
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream accepted [my patch to even _allow_ the location to not be hard-coded](https://github.com/ceuk/rofi-screenshot/pull/7) without a fuss. Feel free to send a patch for this as well.

That said, I'm not sure I'd appreciate the folder hierarchy creation being automatic though (`mkdir -p` tl;dr), I'm tired of programs creating crap in my home.
