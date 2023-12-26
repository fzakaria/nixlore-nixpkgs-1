From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] swhkd: init at unstable-2023-10-16
Date: Tue, 26 Dec 2023 15:10:11 +0000
Message-ID: <276788.r1796426158@nixpkgs.nixlore.dev>
In-Reply-To: <276788@nixpkgs.nixlore.dev>
References: <276788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276788#pullrequestreview-1796426158
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Reason why we are ignoring the original PR for the new package? I see that one is pointing at a 1.2.2 branch and this is latest commit on main. Should we have a stable and unstable or are you just doing unstable? 

Maintainer add commit should be before the new package commit and squash the first 2 commits into one 'swhkd: init at unstable-2023-10-16' after it...
