From: "happenslol" <happenslol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vesktop
Date: Sun, 16 Feb 2025 01:45:36 +0000
Message-ID: <382379.c2661184599@nixpkgs.nixlore.dev>
In-Reply-To: <382379@nixpkgs.nixlore.dev>
References: <382379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382379#issuecomment-2661184599
X-GitHub-Login: happenslol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's really confusing - I have to say that `nix run github:NixOS/nixpkgs#vesktop` works fine for me as well, though. I honestly have no idea how to debug this further, but I can reliably reproduce this on all my machines, and the flag is definitely what makes/breaks it in my case.

Any idea what I could try to narrow the issue down?
