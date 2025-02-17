From: "terrorbyte" <terrorbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcp: init at 0.9.2
Date: Mon, 17 Feb 2025 17:08:01 +0000
Message-ID: <361923.c2663687697@nixpkgs.nixlore.dev>
In-Reply-To: <361923@nixpkgs.nixlore.dev>
References: <361923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361923#issuecomment-2663687697
X-GitHub-Login: terrorbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like my confusion is because `rev` has been a required argument up until about [2 months ago](https://github.com/NixOS/nixpkgs/commit/e9a31f51468e43aaf8df79d10dca5a3d6447877bhttps://github.com/NixOS/nixpkgs/commit/e9a31f51468e43aaf8df79d10dca5a3d6447877b) which this PR is not based off of so the builds were failing missing that argument. Let me rebase and see if the changes work as stated.
