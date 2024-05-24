From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: add mkForAllItems
Date: Fri, 24 May 2024 11:17:12 +0000
Message-ID: <314058.r2076620834@nixpkgs.nixlore.dev>
In-Reply-To: <314058@nixpkgs.nixlore.dev>
References: <314058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314058#pullrequestreview-2076620834
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel ambivalent towards this addition.
While it's good to make this functionality more accessible, it introduces more complexity and a performance overhead.
It'd help to quantify that impact.
It might be possible to optimize the common case of no `mkForAllValues`.
