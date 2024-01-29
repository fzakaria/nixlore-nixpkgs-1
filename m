From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simplify the current, breaking, Keyd module & configs
Date: Mon, 29 Jan 2024 17:14:00 +0000
Message-ID: <284797.c1915198983@nixpkgs.nixlore.dev>
In-Reply-To: <284797@nixpkgs.nixlore.dev>
References: <284797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284797#issuecomment-1915198983
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with you and feel a little guilty about what I created :) This was my first contribution to nixpkgs and I didn't know the best practices. I didn't think that maybe the best solution would be not to introduce complex configuration and just write files as they are.

I'm a bit busy right now. So I'd appreciate it if someone could do it, it's actually going to be a relatively easy change. And I don't really want to do it myself, because I have the feeling that I've already tired people with my breaking changes 🤓

You should ask nixpkgs maintainers about this situation before changing, because all configs are now migrated to `.settings` (instead of `extraConfig`) and writing configs as strings is not desirable afaik.

UPD. I actually like current configuration syntax, but I have a small config. Maybe that is why I don't find it overcomplicated.
