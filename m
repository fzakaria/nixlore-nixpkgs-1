From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] k3s_1_30: 1.30.5+k3s1 -> 1.30.7+k3s1
Date: Mon, 16 Dec 2024 06:36:59 +0000
Message-ID: <365394.c2544724542@nixpkgs.nixlore.dev>
In-Reply-To: <365394@nixpkgs.nixlore.dev>
References: <365394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365394#issuecomment-2544724542
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the cherry pick check fails because `1.30.6+k3s1` was never available on `release-24.11`, this is also the reason why automatic backport fails. Unfortunately, the same thing will happen for all other k3s versions.
