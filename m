From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: parse markdown files with multiple headings
Date: Thu, 07 Dec 2023 19:05:05 +0000
Message-ID: <272329.c1845944290@nixpkgs.nixlore.dev>
In-Reply-To: <272329@nixpkgs.nixlore.dev>
References: <272329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272329#issuecomment-1845944290
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the hint. Indeed, what I needed was _chapters_ not parts.

I can now have [sub-headings](https://github.com/ibizaman/selfhostblocks/commit/5a3e072f3494a5e23b3e23cf706935d35928a3d5) and I could remove [a patch I added](https://github.com/ibizaman/selfhostblocks/commit/25462c657e473d5a9c22ec436aeaddb5be513aa5) because, essentially, I was wrong to use parts instead of chapters. I now understand that parts is really a way to just split a long file into multiple ones and not how to break a book into chapters.

Now, documentation for my project looks beautiful! https://shb.skarabox.com/

Thank you @pennae
