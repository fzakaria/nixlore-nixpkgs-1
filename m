From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] qt5: cross compile with a clean separation of build and host binaries
Date: Thu, 05 Feb 2026 19:15:50 +0000
Message-ID: <267311.c3855708010@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311#issuecomment-3855708010
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, there's now a second track with simpler changes in #487372. But since they're required for everything else and GitHub doesn't seem to have stacked PRs, for now I'm keeping them here too.

Also the checks are exploding on me for the second day: yesterday it was formatting that I can't get out of `nixfmt 1.2.0` locally and today it's some non-existing changes to the files I didn't touch. Could the latter be related to `
python3Packages` in commit messages?
