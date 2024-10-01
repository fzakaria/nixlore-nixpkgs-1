From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: Restrict test execution inside nixosTests for Linux devices
Date: Tue, 01 Oct 2024 21:22:17 +0000
Message-ID: <345722.c2387099621@nixpkgs.nixlore.dev>
In-Reply-To: <345722@nixpkgs.nixlore.dev>
References: <345722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345722#issuecomment-2387099621
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Meanwhile, I think that this should not forbid the value of this pull request, as this solves a real problem and other derivations do the same already.

Could you open a tracking issue (if there isn't one already) and link to it in a comment. So we can just grep and replace all the occurrences of this hack when the underlying issue is fixed.
