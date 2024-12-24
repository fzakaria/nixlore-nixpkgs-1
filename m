From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update-python-libraries: migrate git revs to tag
Date: Tue, 24 Dec 2024 09:24:30 +0000
Message-ID: <362222.c2560890502@nixpkgs.nixlore.dev>
In-Reply-To: <362222@nixpkgs.nixlore.dev>
References: <362222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362222#issuecomment-2560890502
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I what I wrote was ambiguous: To stop depending on `src.tag` in meta; specifically depending on any internal state of `src` at all.

You'd necessarily need to pass the tag to the "constructor" of `src` anyways, so simply re-use that same declaration for changelog instead.
