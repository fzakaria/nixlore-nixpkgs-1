From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chrony: 4.5 -> 4.6.1; move to by-name
Date: Thu, 10 Oct 2024 12:49:45 +0000
Message-ID: <346858.c2405001054@nixpkgs.nixlore.dev>
In-Reply-To: <346858@nixpkgs.nixlore.dev>
References: <346858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346858#issuecomment-2405001054
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @fpletz was actually chiming in to tell me that I don't need to as many individual commits as initially requested, trying to save me work, not squashing down fine-grained commits.

Yup, that was my intention. Some degree of separation in the commits does makes sense but we don't have to be too pedantic about it. Generally, I don't like nitpicking in PRs and tend to just force push my nitpicks rather than put the burden on the PR author to fix minor issues.

My personal interpretation of the rules is that we should make it easy to revert or backport something that later turns out to break something. Changes like formatting or the by-name move most probably won't get reverted so that's fine. The version bump might if we find issues with the release that can't be trivially fixed.

Anyway, thanks everyone for chiming in here and @vifino for separating the commits. :tada:
