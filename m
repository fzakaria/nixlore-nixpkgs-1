From: "tris203" <tris203@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rzls: init at 9.0.0-preview.25052.3
Date: Wed, 08 Jan 2025 22:06:34 +0000
Message-ID: <371923.c2578763437@nixpkgs.nixlore.dev>
In-Reply-To: <371923@nixpkgs.nixlore.dev>
References: <371923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371923#issuecomment-2578763437
X-GitHub-Login: tris203
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > duplicate of #371569 but with a slightly newer version @bretek do you have a preference over which one we go with? seems we came up with almost exactly the same thing
> 
> @tris203 😄 they do look very similar. I prefer mine because I've removed a lot of the flags and comments that seem to be unnecessary / specific to roslyn-ls. I've also now added an update script and brought my pull request up to 25052.3

i agree, yours is cleaner. especially with the update script @bretek. would you be willing to cherry pick my maintainer commit onto your branch, and me as a maintainer in your derivation?
