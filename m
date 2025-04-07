From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.koi: 0.4 -> 0.5
Date: Mon, 07 Apr 2025 23:44:47 +0000
Message-ID: <396826.c2784873123@nixpkgs.nixlore.dev>
In-Reply-To: <396826@nixpkgs.nixlore.dev>
References: <396826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396826#issuecomment-2784873123
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has a few hardcoded references to external programs, these should be patched: https://github.com/baduhai/Koi/blob/7f4b314f2ffadb60a371f1842e8953ea5acde44c/src/utils.cpp#L243
