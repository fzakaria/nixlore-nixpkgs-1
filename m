From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Wed, 26 Mar 2025 23:30:38 +0000
Message-ID: <387072.c2755996099@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-2755996099
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If, as a committer, you want to actually do a change that you missed in the first round of review, you can do as I did on one PR after being alerted to a frustrating experience in the making, and grab the PR locally or in Codespaces/github.dev (hit `,` or `.` IIRC?) and just fix the suggestion, force push, test, then merge it immediately. (also I would like auto merge, but i think it is not possible without making ofborg checks required and those take forever, when i have 3 platforms on my desk).

We make contributors apply trivial changes themselves, and this is a waste of everyone's time. Partially this is a lack of GitHub support for editing commits, but it's not the whole picture. In the Lix project on Gerrit, if I want to do this to someone's change, I just click the file, make the edit, apply the edit batch, then approve the change such that the contributor can merge it themselves as soon as it passes CI. This notably does not require *me* look at it again.
