From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Mon, 09 Sep 2024 07:15:04 +0000
Message-ID: <330708.c2337311726@nixpkgs.nixlore.dev>
In-Reply-To: <330708@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#issuecomment-2337311726
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> defaults in coolwsd.xml.in are not exactly the same as built-in default values defined in [COOLWSD.cpp](https://github.com/CollaboraOnline/online/blob/cp-24.04.6-3/wsd/COOLWSD.cpp#L2033-L2205) despite the comment saying the opposite.

This should probably be reported upstream, even if you already implemented a workaround.
