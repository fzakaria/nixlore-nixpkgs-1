From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] uhd: 4.6.0.0 -> 4.7.0.0
Date: Sat, 16 Nov 2024 11:29:06 +0000
Message-ID: <349079.c2480529879@nixpkgs.nixlore.dev>
In-Reply-To: <349079@nixpkgs.nixlore.dev>
References: <349079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349079#issuecomment-2480529879
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @bcdarwin

Would have been good to get a ping about the reintroduction of an old SWIG version as we have been specifically trying to cut down on them. SInce the latest GNU Radio uses SWIG 4 I imagine it should not be too difficult to backport whatever change made that possible.
