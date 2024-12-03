From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handheld-daemon: 3.6.1 -> 3.7.0
Date: Tue, 03 Dec 2024 18:01:14 +0000
Message-ID: <361364.c2515245757@nixpkgs.nixlore.dev>
In-Reply-To: <361364@nixpkgs.nixlore.dev>
References: <361364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361364#issuecomment-2515245757
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As long as we're cleaning stuff up, can you please change the license from MIT to GPL 3, to reflect changes made upstream? I've been meaning to send one for that.

Sure, done.



> Also, how do you decide when it's okay to use `with`? I see one case in this PR where you're using it, and another where you've decomposed one into `lib.` calls.

It is generally recommended to avoid the `with` pattern as they can be quite unpredictable. I tend to remove them (especially from `meta`) when I come across them.
