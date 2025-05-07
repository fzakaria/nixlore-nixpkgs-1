From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 3.1.73 -> 4.0.8
Date: Wed, 07 May 2025 14:12:52 +0000
Message-ID: <380263.c2858757998@nixpkgs.nixlore.dev>
In-Reply-To: <380263@nixpkgs.nixlore.dev>
References: <380263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380263#issuecomment-2858757998
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @RossComputerGuy. I assume that's gotta be something else on master breaking nixpkgs-review. I think I've got all the darwin test suite failures removed with this latest force push (can try to add some back in later, but the fact that this re-enables most tests at all on darwin is already a pretty good improvement over the status quo). This is building locally, and I'll try out nixpkgs-review again, having rebased on the latest nixpkgs head.
