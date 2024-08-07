From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] open-webui: init at 0.2.4
Date: Wed, 07 Aug 2024 05:19:01 +0000
Message-ID: <332412.c2272637742@nixpkgs.nixlore.dev>
In-Reply-To: <332412@nixpkgs.nixlore.dev>
References: <332412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332412#issuecomment-2272637742
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No.

At the time of writing my initial comment, version 0.3.11 had not yet been merged. Had it been available, I would have recommended using it immediately.

However, the primary point I want to emphasize is that evaluating software stability is not within our mandate as contributors. Our responsibility here is to facilitate the backporting process, not to judge the stability or features of the software.

The task of assessing stability can be subjective and is often an ongoing, never-ending process. Different contributors might have varying opinions on what constitutes 'stable' software, leading to potential delays and indecision. Our focus should remain on the technical aspects of backporting the required changes.

By continuously debating the stability of each new version, we risk creating a cycle where no version is ever deemed 'stable enough', thus stalling progress. It's essential to adhere to the defined objectives of our contribution, which in this case, is to backport the specified version.

Therefore, I stand by my recommendation to proceed with backporting the very latest version available and ensuring that all necessary cherry-picked commits are backported.
