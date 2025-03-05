From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: extremely lightweight fixes to support FreeBSD build
Date: Wed, 05 Mar 2025 19:30:21 +0000
Message-ID: <387230.c2701877347@nixpkgs.nixlore.dev>
In-Reply-To: <387230@nixpkgs.nixlore.dev>
References: <387230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387230#issuecomment-2701877347
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't switch stuff to unix because that includes yet more stuff, such as the rest of the BSDs. However, with these extremely simple patches, it is unlikely that it will actually break on other unices, so I'll mark it as such.
