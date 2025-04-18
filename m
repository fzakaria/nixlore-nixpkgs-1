From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/anubis: Fix defaultOptions not applying user-defined settings
Date: Fri, 18 Apr 2025 14:13:52 +0000
Message-ID: <398790.c2815531334@nixpkgs.nixlore.dev>
In-Reply-To: <398790@nixpkgs.nixlore.dev>
References: <398790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398790#issuecomment-2815531334
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh goodness, I just noticed the botPolicy option isn't actually implemented in the module as far as I can tell, so it just does nothing. I would just go ahead and fix that too in this PR but I gotta get some sleep, so I'll have to work on that later. This PR should be fine to merge in the meantime though, I (or someone else) can always just make another one.
