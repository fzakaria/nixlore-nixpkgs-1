From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davis: 5.0.2 -> 5.1.2
Date: Thu, 19 Jun 2025 10:41:04 +0000
Message-ID: <416345.c2987610251@nixpkgs.nixlore.dev>
In-Reply-To: <416345@nixpkgs.nixlore.dev>
References: <416345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416345#issuecomment-2987610251
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (The builds don't ❌ because sometimes the builds are flaky and should not block merging if the build is tested properly locally)

Thanks for bringing this to my attention, I wasn't aware of that. I'll watch the checks more closely in the future.

In any case, it was not a flaky build, upstream changed the tag so the hash was wrong. I have pushed a fix. The package builds and the nixos tests pass locally for me know, let's see what ofborg says....
