From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin.core: patch ttfdump buffer overflow, CVE 2024-25262
Date: Sun, 24 Mar 2024 21:07:28 +0000
Message-ID: <298721.c2016943476@nixpkgs.nixlore.dev>
In-Reply-To: <298721@nixpkgs.nixlore.dev>
References: <298721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298721#issuecomment-2016943476
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a few packages (eg. python3.11-biopython-1.83) seem to fail to build after this, unsure if they were already failing before.
