From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] samba: 4.19.5 -> 4.20.0, ldb: 2.8.0 -> 2.9.0
Date: Sat, 06 Apr 2024 13:32:08 +0000
Message-ID: <300156.c2041083156@nixpkgs.nixlore.dev>
In-Reply-To: <300156@nixpkgs.nixlore.dev>
References: <300156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300156#issuecomment-2041083156
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Samba team!

This PR broke the build of sssd, because it is incompatible with Samba 4.20.
Could someone review my PR to fix the `sssd` build, please? :pray: 

Here is the link: https://github.com/NixOS/nixpkgs/pull/302102
Also see issue #302062
