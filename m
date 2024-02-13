From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [BUG] buildDotnetModule fails to publish with `-p:PublishAot=true`
Date: Tue, 13 Feb 2024 13:20:08 +0000
Message-ID: <280923.c1941502330@nixpkgs.nixlore.dev>
In-Reply-To: <280923@nixpkgs.nixlore.dev>
References: <280923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280923#issuecomment-1941502330
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a different restore than I was using, but it doesn't make a difference. Unless I use #267743 the build fails. Here's my reproducer repo: https://codeberg.org/adamcstephens/fsharpplay
