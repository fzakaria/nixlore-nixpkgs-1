From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatic `finalAttrs` pattern migration
Date: Wed, 06 Mar 2024 21:01:15 +0000
Message-ID: <293452.c1981779055@nixpkgs.nixlore.dev>
In-Reply-To: <293452@nixpkgs.nixlore.dev>
References: <293452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293452#issuecomment-1981779055
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like it has potential to silently break packages that don't have enough unit tests due to subtle differences in semantics.
