From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_7-full: Enable xev{d,e} on Darwin systems
Date: Wed, 31 Jul 2024 21:28:00 +0000
Message-ID: <328428.c2261493076@nixpkgs.nixlore.dev>
In-Reply-To: <328428@nixpkgs.nixlore.dev>
References: <328428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328428#issuecomment-2261493076
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jopejoe1, I loved the idea of `availableOn` but it doesn't seem to look at `meta.broken` : /

@Atemu, kinda assumed we either wanted explicit control over what features *should* not be broken or that it causes more evaluation than we want or something. I'll ask around to see if anyone knows of a problem with doing this.

@emilazy, I'll mark this as ready for review as-is for now. If there's no problem with using `meta.broken` for the default value we could consider adding it to all (or just some) of the features. I'll try to get access to the community aarch64-linux to fix xev{d,e}, you nerdsniper -_-
