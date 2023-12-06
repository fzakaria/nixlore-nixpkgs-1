From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitkraken: commit graph not rendered
Date: Wed, 06 Dec 2023 23:31:14 +0000
Message-ID: <267434.c1843855042@nixpkgs.nixlore.dev>
In-Reply-To: <267434@nixpkgs.nixlore.dev>
References: <267434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267434#issuecomment-1843855042
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sheepforce I have just been reminded that I had to disable the bundled git binary to make the graph work. Could you try to:
1. Enable back the new commit graph (`Preferences > Experimental > New Commit Graph`)
2. Set the « Git executable » to the non-bundled one (`Preferences > Experimental > Git Executable`)

Make sure that you don’t see the errors related to `libGL` with these settings. If you still see them, I believe a fix could be applied but it should be on its own PR IMO.
