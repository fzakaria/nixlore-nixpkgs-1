From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5: refactor to reduce downstream closure size
Date: Sun, 31 Dec 2023 07:25:18 +0000
Message-ID: <277224.c1872769463@nixpkgs.nixlore.dev>
In-Reply-To: <277224@nixpkgs.nixlore.dev>
References: <277224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277224#issuecomment-1872769463
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, well this branch was based on the merge-base of staging and master so that shouldn't be an issue if you're testing the branch head. AFAIR nixpkgs-review uses a merge commit so maybe that's why you're noticing caching issues with that tool, idk if that's configurable. It should be feasible to build all the changed derivations vs. `HEAD^`.
