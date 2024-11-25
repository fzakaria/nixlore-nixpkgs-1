From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnugrep: enable tests on x64 darwin
Date: Mon, 25 Nov 2024 20:50:14 +0000
Message-ID: <359106.r2459599969@nixpkgs.nixlore.dev>
In-Reply-To: <359106@nixpkgs.nixlore.dev>
References: <359106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359106#pullrequestreview-2459599969
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Gets past the first `gnugrep` in the bootstrap (not sure if that runs tests though). Will probably merge tomorrow.

@trofi It would be interesting to see if this gives us any clues for the `grep` issues.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
