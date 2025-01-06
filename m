From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There is no tag 24.11
Date: Mon, 06 Jan 2025 22:38:07 +0000
Message-ID: <365885.c2574048732@nixpkgs.nixlore.dev>
In-Reply-To: <365885@nixpkgs.nixlore.dev>
References: <365885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365885#issuecomment-2574048732
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you like updates on your  system `github:nixos/nixpkgs/nixos-24.11` is correct.

All other 2 options  (the old 24.05 and the new `branch-off-24.11`) are NEVER changing tags at the date of branch off.

So not the new state is confusing about the tag, but the old was unintentionally confusing, as that situation was not explicitly named somewhere.
Tho i understand that you might be uncomfortable with choosing nixos as channel name, when not running on nixos, tho it does not magically install more content.

You might want to check https://status.nixos.org/ or https://wiki.nixos.org/wiki/Channel_branches about documentation which channels are available.


If you like unstable, you could also follow `nixpkgs-unstable` instead (which contains less packages than `nixos-unstable`).
