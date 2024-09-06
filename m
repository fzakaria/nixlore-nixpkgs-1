From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ranger: make ueberzug default for image preview
Date: Fri, 06 Sep 2024 04:11:06 +0000
Message-ID: <324319.c2333197913@nixpkgs.nixlore.dev>
In-Reply-To: <324319@nixpkgs.nixlore.dev>
References: <324319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324319#issuecomment-2333197913
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to tag you in my review, @toonn. I think my argument is valid, we should not remove `w3m` and break image preview for people that do have it set as their image viewer in their `~/.config/ranger/rc.conf`.
