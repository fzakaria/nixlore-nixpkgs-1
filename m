From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 8.3 -> 8.4
Date: Fri, 28 Mar 2025 21:43:37 +0000
Message-ID: <394112.c2762625481@nixpkgs.nixlore.dev>
In-Reply-To: <394112@nixpkgs.nixlore.dev>
References: <394112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394112#issuecomment-2762625481
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For selfoss 2.19, there is at least one known issue on PHP 8.4 I know of:

- https://github.com/fossar/selfoss/pull/1518

There might be also some issues with dependencies but I have successfully forgotten them.

I really should finish 2.20 release, though I probably won't get to it before May.

So I would recommend pinning selfoss to 8.3 for now.
