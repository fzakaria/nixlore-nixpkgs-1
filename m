From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [BUG] buildDotnetModule fails to publish with `-p:PublishAot=true`
Date: Thu, 15 Feb 2024 15:59:24 +0000
Message-ID: <280923.c1946397514@nixpkgs.nixlore.dev>
In-Reply-To: <280923@nixpkgs.nixlore.dev>
References: <280923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280923#issuecomment-1946397514
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

   I might be using the PR then. Would have to check later.   On Tue, Feb 13, 2024 at 2:20 PM, Adam C. Stephens ***@***.***> wrote:  
That's a different restore than I was using, but it doesn't make a difference. Unless I use #267743 the build fails. Here's my reproducer repo: https://codeberg.org/adamcstephens/fsharpplay

—Reply to this email directly, view it on GitHub, or unsubscribe.You are receiving this because you authored the thread.Message ID: ***@***.***>
