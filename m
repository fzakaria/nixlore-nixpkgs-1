From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvfs: support cross compilation
Date: Wed, 25 Oct 2023 06:59:13 +0000
Message-ID: <263175.r1696511107@nixpkgs.nixlore.dev>
In-Reply-To: <263175@nixpkgs.nixlore.dev>
References: <263175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263175#pullrequestreview-1696511107
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I prefer having a patch that introduces meta-variables + search-replace, because only search-replace can easily bitrot. But it's not a blocker.

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
