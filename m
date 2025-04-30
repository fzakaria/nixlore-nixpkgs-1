From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: 2.4.0 upgrade broken
Date: Wed, 30 Apr 2025 21:08:24 +0000
Message-ID: <402135.c2843286311@nixpkgs.nixlore.dev>
In-Reply-To: <402135@nixpkgs.nixlore.dev>
References: <402135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402135#issuecomment-2843286311
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rhoriguchi I've actually tried setting the option and it said that the option was ignored, could you get this option to work? Putting a secret into the nix store should only happen with a warning. I think the way I've highlighted above is the more correct approach with NixOS (which could even remain backwards compatible).

Also, the previous PR should have also been added to the NixOS changelog https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2505.section.md if you could add it there would be great.

On top of that, do you know how I can get back to the dashboard on localhost? It seems that your contribution broke that functionality if I understand the documentation correctly this functionality should still be available?
