From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfs: remove recommendations to use zfs_unstable, update deprecated `--replace`
Date: Wed, 30 Oct 2024 15:11:08 +0000
Message-ID: <352386.c2447475907@nixpkgs.nixlore.dev>
In-Reply-To: <352386@nixpkgs.nixlore.dev>
References: <352386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352386#issuecomment-2447475907
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it’s fine to wait (I don’t use zfs_unstable, so doesn’t matter to me anyway), but I want to point out that if one is using zfs_unstable, that always comes with risk of such bugs existing but being unknown to either us or upstream. I’ll mark this draft for now while we discuss (though otherwise this PR is “ready” and review on other aspects is welcome).
