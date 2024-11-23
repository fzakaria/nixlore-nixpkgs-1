From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-software: no explore and search content after update
Date: Sat, 23 Nov 2024 03:38:54 +0000
Message-ID: <358118.c2495275710@nixpkgs.nixlore.dev>
In-Reply-To: <358118@nixpkgs.nixlore.dev>
References: <358118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358118#issuecomment-2495275710
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is probably caused by 81566487f3a887c17b7517d1ee40007022141950 (cc @wegank)? Reverting this fixes the issue for me.
