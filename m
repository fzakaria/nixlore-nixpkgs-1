From: "tjkirch" <tjkirch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 125.0.3 does not change cursor when hovering hyperlinks
Date: Thu, 01 Aug 2024 22:41:19 +0000
Message-ID: <312986.c2264139878@nixpkgs.nixlore.dev>
In-Reply-To: <312986@nixpkgs.nixlore.dev>
References: <312986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312986#issuecomment-2264139878
X-GitHub-Login: tjkirch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this issue because with the 128.0.3 update, Firefox started using a hand cursor over links.  I didn't like it because it's backward from the normal one - it's not the hand in the first screenshot of this issue, it's a bigger black one pointing to the right.  Thankfully, setting `widget.gtk.legacy-cursors.enabled` reverted it to a standard arrow over links.
