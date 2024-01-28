From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmg: Fix licensing
Date: Sun, 28 Jan 2024 20:29:24 +0000
Message-ID: <282774.c1913713060@nixpkgs.nixlore.dev>
In-Reply-To: <282774@nixpkgs.nixlore.dev>
References: <282774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282774#issuecomment-1913713060
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have fixed the automatic bump (and bumped it again). If you can verify that it works now, we can:

1. merge the bump
2. rebase this & adjust it to be only the new option + `meta.license` fixes
3. merge this
