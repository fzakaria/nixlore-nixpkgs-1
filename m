From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mlterm: unbreak
Date: Sun, 05 Jan 2025 14:16:23 +0000
Message-ID: <370949.c2571641817@nixpkgs.nixlore.dev>
In-Reply-To: <370949@nixpkgs.nixlore.dev>
References: <370949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370949#issuecomment-2571641817
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the detailed response @emilazy. I fully support your opinion. A few notes to add:

Mlterm hopefully will get a new release soon. I subscribed to this issue:

-  https://github.com/arakiken/mlterm/issues/115 .

Until then, I created an alternative PR for the fixes requested here at:

- https://github.com/NixOS/nixpkgs/pull/371141

And there, I used `uim`'s (almost) latest Git HEAD (along with the refreshed patches etc.), as I doubt they'll tag a new release anytime soon. I also chose to patch mlterm.
