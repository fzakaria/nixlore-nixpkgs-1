From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: godot_4-mono
Date: Tue, 12 Nov 2024 02:01:07 +0000
Message-ID: <355073.c2469440010@nixpkgs.nixlore.dev>
In-Reply-To: <355073@nixpkgs.nixlore.dev>
References: <355073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355073#issuecomment-2469440010
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sounds like a low memory + low cores issue. LTO can require huge amount of RAM, especially if it's a big package.

That makes sense for RAM, but it seems to be running out of /tmp/ storage.

Still, based on how long this takes to compile, and how many cores it can max out, I think `big-parallel` makes sense, so I've put that in my PR: #355322.  Reviews would be appreciated.
