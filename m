From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update platform support
Date: Tue, 06 May 2025 02:26:57 +0000
Message-ID: <401821.c2853105792@nixpkgs.nixlore.dev>
In-Reply-To: <401821@nixpkgs.nixlore.dev>
References: <401821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401821#issuecomment-2853105792
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the real value from this PR is not the reclassification of the tier system, but instead the table that is being added. As has been pointed out in the thread there is a lot of nuance around the individual platforms, and what could make them exist in various tiers (the tier 1.5, 2.5 discussions). I think that if we dropped the view of listing them per tier, and instead moved to a large table with various columns for the important tidbits with the tiers simply being another column for a platform, there would be a lot to gain.

My rough idea for this looks like https://gist.github.com/haylinmoore/d7df294f6997fa83c87e77e519e16fda though there is definitely work to be done with what columns exist and the preamble that gives a short explanation of the RFC46 tiers sections. This would lean us toward the zig way of presenting tiers (https://ziglang.org/download/0.14.0/release-notes.html#Target-Support), and away from rust support tier (https://doc.rust-lang.org/beta/rustc/platform-support.html), which given the nuance of each platform seems to be clearly where we should fall due to the insufficiency of tier numbers alone.

In addition, I think it would be nice if we had issues on nixpkgs (maybe there is a better repo?) for each platform where discussions specifically around it's tier can be kept and the reasons community members give when trying to justify a given tier can stay. Each platforms' issue could be linked in the tier column of the table.

To me this seems like a way this PR could move forward with the community getting a real benefit out of it.
