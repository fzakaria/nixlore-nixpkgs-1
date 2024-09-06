From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway display scaling is broken when using flakes
Date: Fri, 06 Sep 2024 16:37:20 +0000
Message-ID: <339933.c2334433104@nixpkgs.nixlore.dev>
In-Reply-To: <339933@nixpkgs.nixlore.dev>
References: <339933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339933#issuecomment-2334433104
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @sburris0, not to pile on but @eclairevoyant is right. Done correctly, a conversion to flake should result in effectively no change to evaluated derivations and their outputs. Something else must be afoot here, and I also agree that it will be hard to track down without being able to glance through your pre-post conversion Nix config. Best of luck, there's lots of helpful people in Matrix if you want something more real-time.
