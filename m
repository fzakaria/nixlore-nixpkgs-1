From: "spearman" <spearman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 125.0.3 does not change cursor when hovering hyperlinks
Date: Fri, 14 Jun 2024 18:23:43 +0000
Message-ID: <312986.c2168546168@nixpkgs.nixlore.dev>
In-Reply-To: <312986@nixpkgs.nixlore.dev>
References: <312986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312986#issuecomment-2168546168
X-GitHub-Login: spearman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the Firefox bug tracker: setting `widget.gtk.legacy-cursors.enabled` to `true` in `about:config` in Firefox fixed it for me
