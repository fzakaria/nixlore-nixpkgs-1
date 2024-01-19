From: "bohanubis" <bohanubis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mesa-nvk
Date: Fri, 19 Jan 2024 06:19:15 +0000
Message-ID: <280326.c1899831137@nixpkgs.nixlore.dev>
In-Reply-To: <280326@nixpkgs.nixlore.dev>
References: <280326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280326#issuecomment-1899831137
X-GitHub-Login: bohanubis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~@getchoo well yeah it would be much appreciated if you can benchmark the performance in a game or check your journalctl just like I did~~

Its really as easy as
vkmark -L
And vkmark -D your-card-uuid

And I would guess the problem is that the gsp symlink isn't named gsp but gsp.xz

Well I already did some tests
https://gitlab.freedesktop.org/mesa/mesa/-/issues/10384#note_2245598
And I made this comment in the nouveau side
So is there a way to temporarily change that name or even delete the link and just copy the files
