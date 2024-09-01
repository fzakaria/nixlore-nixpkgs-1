From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: adds maintainer, adds automatic updating
Date: Sun, 01 Sep 2024 14:51:45 +0000
Message-ID: <338768.c2323376459@nixpkgs.nixlore.dev>
In-Reply-To: <338768@nixpkgs.nixlore.dev>
References: <338768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338768#issuecomment-2323376459
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy I reached out on Matrix afterwards, it is not a communication error. They fully understand that I'm using the latest release, but they don't want to make a new release with the fixes, and maybe, maybe not, 0.3.2 does not contain the fixes (even though as you state, the issue was closed before a release was made). I've added a screenshot with the very short "correspondence" :)

![image](https://github.com/user-attachments/assets/7d1703e2-af0f-4cb6-8bac-d8c2b7102c38)

Yeah, that statement is also what worries me quite a lot. This might just be an edge case, that's _very_annoying (see screenshot in my linked issue in the first comment), and maybe it's not a problem in the future.

Whatever way we end up going, having the `updateScript` would be nice for the future anyways (we can just change it to track releases, depending on what we figure out here).

I originally opened this PR as a way of getting feedback. Should have been an issue instead maybe, but I've changed the status to reflect it's WIP :)
