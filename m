From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update cursor to 0.44.11, add multi-platform support, modify update sh
Date: Mon, 06 Jan 2025 00:01:07 +0000
Message-ID: <371260.c2571799622@nixpkgs.nixlore.dev>
In-Reply-To: <371260@nixpkgs.nixlore.dev>
References: <371260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371260#issuecomment-2571799622
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All right, I mentioned a refactor. 

First step: we normally break apart the "version update" step from the "add new platforms" step. Rather than have you split this into two commits and manage them both, I'm submitting a PR for the update: #371295 

I would like to have you review it. 

1. Click on #371295 to go to its PR page.
2. Look at the title: `code-cursor: 0.44.9 -> 0.44.11`. This is the team standard for naming PRs: the package name, colon, then what you changed. Go ahead and update the title on your PR when you have a chance.
3. You would normally look at the template in the description showing what I changed, tested, etc. Since this is a simple update, I just gave a note on how I updated, built, and tested it.
4. Look down at the box below listing all of the checks. You would normally wait until all of these pass. (If any fail, it's up to the submitter to fix.)
5. Now look above the description. There's a series of tabs -- Conversation | Commits | Checks | Files Changed. Click on **Files Changed**
6. You'll see a diff of what changed. You can make comments, but let's not worry about this now. 
8. Click the "review changes" dropdown and select **approve** then submit. You've approved your first PR! (Sometimes reviewers will include a comment such as "LGTM" for "Looks Good To Me")
9. Then we wait until one of the committers comes along and merges it. A simple version bump with very few comments normally gets merged pretty quickly.

Once this merges, I'll tell you how to get the changes into your branch. (Hint, you update `nixpkgs` then **rebase** on top of that to bring your branch up to date.)

(We'll get to managing multiple commits in a PR later. One step at a time! You'll want to add your name to the list of maintainers soon and we'll use it as the example.)
