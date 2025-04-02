From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A Godot update policy (similar to the current CPython Update Schedule)
Date: Wed, 02 Apr 2025 13:03:09 +0000
Message-ID: <395470.c2772499437@nixpkgs.nixlore.dev>
In-Reply-To: <395470@nixpkgs.nixlore.dev>
References: <395470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395470#issuecomment-2772499437
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I agree with all your policy points, and I was planning on doing pretty much exactly what you described.

This is the change that added 4.4:

https://github.com/NixOS/nixpkgs/pull/387031

There was brief discussion of backporting it, but the original version was replacing 4.3 with 4.4, which wouldn't have been acceptable.

It ended up supporting 4.3 and 4.4 side-by-side, so I don't really see why it couldn't be backported, as long as we keep `godot_4{,-mono,-export-templates}` pointed at 4.3.
