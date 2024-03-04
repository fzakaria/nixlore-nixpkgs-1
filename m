From: "katrinafyi" <katrinafyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antlr: symlink jar instead of copying
Date: Mon, 04 Mar 2024 22:24:59 +0000
Message-ID: <293178.c1977573999@nixpkgs.nixlore.dev>
In-Reply-To: <293178@nixpkgs.nixlore.dev>
References: <293178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293178#issuecomment-1977573999
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao are you the right person for antlr (there's no-one in maintainers)?

What do you think? The rebuilds can also be reduced if we only change jarLocation and not antlr (at the very small cost of duplicating the small jar file).
