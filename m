From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: kDrive
Date: Tue, 16 Jun 2026 10:17:21 +0000
Message-ID: <380995.c4717495181@nixpkgs.nixlore.dev>
In-Reply-To: <380995@nixpkgs.nixlore.dev>
References: <380995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380995#issuecomment-4717495181
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @FelixLusseau, sorry for the delay in getting back to you!

I took a look at your derivation. It seems like we're ultimately doing mostly the same things, though my base approach is a bit simpler, which might be easier to maintain long-term. That said, your desktop file handling is a great addition as I didn't tackle it in my version.

I'm also curious about the parallel building: is there a specific bottleneck you were trying to solve there?

I'm a bit short on time right now to update my derivation to 3.8.5. Would you be interested in taking my simpler base, adding your desktop file improvements to it, and bumping it to 3.8.5?

If you're up for it, feel free to open a Draft PR against nixpkgs and tag me. We can use that PR to iron out any final issues together.

Let me know what you think!
