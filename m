From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_`libfprint-2-tod1-broadcom`_5.12.018_?= =?utf-8?q?=E2=86=92_6.1.26?=
Date: Mon, 16 Jun 2025 05:07:12 +0000
Message-ID: <343133.c2975117987@nixpkgs.nixlore.dev>
In-Reply-To: <343133@nixpkgs.nixlore.dev>
References: <343133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343133#issuecomment-2975117987
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahhh, I see what you mean, I just had a look at the commit history of the cv3 repository. Thanks for pointing me to it!

Given that they took the cv3plus out, I think I will indeed update the cv3 driver (to the now current 5.14.83) sometime in the near future (which might still take a bit until I find the time myself 😅…). When I get the time to work on it, I'll open a new issue for the update of the cv3 driver to 5.14.83 and will close this one with a corresponding comment; if someone needs the cv3plus, they can open a new package request and we can see whether one can adapt the approach from my cv3 package.

Let me know if you manage to reproduce the buggy behavior on Ubuntu (but no hurry!).
