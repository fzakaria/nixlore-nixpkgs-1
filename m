From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[24.05]_mattermost:_9.5.4_=E2=86=92_9.5.6?=
Date: Sat, 08 Jun 2024 15:54:34 +0000
Message-ID: <318000.c2156084782@nixpkgs.nixlore.dev>
In-Reply-To: <318000@nixpkgs.nixlore.dev>
References: <318000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318000#issuecomment-2156084782
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cherry-pick check has failed because the source commit mentioned in the commit message 8f596b058501f45e0b0650d741faf63a42debacd is not present in the NixOS/nixpkgs repository.

Both 33d978ebc069f3d826e52f09b489339996e53688 and d9dab762a00ec112eb139e7b9d806777a9b173b6 should have been cherrypicked (`git cherry-pick -x 33d978ebc069f3d826e52f09b489339996e53688 d9dab762a00ec112eb139e7b9d806777a9b173b6`) in this PR. Nonetheless the end result looks OK :)
