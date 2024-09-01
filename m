From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/foot: misc usability improvements of module
Date: Sun, 01 Sep 2024 12:24:45 +0000
Message-ID: <338636.c2323317721@nixpkgs.nixlore.dev>
In-Reply-To: <338636@nixpkgs.nixlore.dev>
References: <338636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338636#issuecomment-2323317721
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about only supporting bundled themes in `programs.foot.theme` but also mentioning other themes can be added using `programs.foot.settings.main.include` in the description of `programs.foot.theme`?

In this way, we probably resolves sternenseemann's concern about frustration while keeping the module simpler.
