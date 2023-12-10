From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Linux stable ext4 data corruption bug in kernel < 6.1.66
Date: Sun, 10 Dec 2023 16:02:06 +0000
Message-ID: <273375.c1849004452@nixpkgs.nixlore.dev>
In-Reply-To: <273375@nixpkgs.nixlore.dev>
References: <273375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273375#issuecomment-1849004452
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this was already dealth with:

* https://github.com/NixOS/nixpkgs/pull/272872
* https://github.com/NixOS/nixpkgs/commit/591c57a696c9b0cc1fb3e4f81e74bc85b228b6ce#comments

Currently building on Hydra: https://nixpk.gs/pr-tracker.html?pr=272872
