From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freeplane fails on startup
Date: Wed, 09 Oct 2024 15:43:10 +0000
Message-ID: <346419.c2402691090@nixpkgs.nixlore.dev>
In-Reply-To: <346419@nixpkgs.nixlore.dev>
References: <346419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346419#issuecomment-2402691090
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see we have already reported this issue upstream at https://github.com/freeplane/freeplane/issues/2064, but they assumed it was a problem with the packaging.

Now that we've identified that it's a nondeterminism in the Gradle build, I'm not so sure - I'll add a note there.

(disabling parallelism indeed appears to work, but is more of a workaround than a fix, and it's hard to say it'll fix it reliably)
