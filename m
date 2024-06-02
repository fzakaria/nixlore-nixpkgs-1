From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-fame: 2.5.2 -> 3.1.1
Date: Sun, 02 Jun 2024 20:03:54 +0000
Message-ID: <316543.c2144004846@nixpkgs.nixlore.dev>
In-Reply-To: <316543@nixpkgs.nixlore.dev>
References: <316543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316543#issuecomment-2144004846
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we don't need to wait for release we can just cherry pick https://github.com/oleander/git-fame-rb/issues/137 via fetchpatch

also, when i tested on some of my repos,  I didn't have that issue
