From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brickstore: init at 0-unstable-2024-05-02
Date: Thu, 09 May 2024 13:53:28 +0000
Message-ID: <309937.c2102708456@nixpkgs.nixlore.dev>
In-Reply-To: <309937@nixpkgs.nixlore.dev>
References: <309937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309937#issuecomment-2102708456
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see you're struggling a bit, but no worries! So make sure to run `git reflog` and take ***a close look*** at which line was the one before all the extra commits, **the one where you had your original 5 commits**, then just do `git reset --hard HEAD@{X}` *(`X` being whatever number you need based on your local history)* and start the rebase again, *you don't need to make any extra commits*.
