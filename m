From: "huwaireb" <huwaireb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mpv-unwrapped
Date: Wed, 19 Jun 2024 09:10:54 +0000
Message-ID: <319270.c2178168747@nixpkgs.nixlore.dev>
In-Reply-To: <319270@nixpkgs.nixlore.dev>
References: <319270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319270#issuecomment-2178168747
X-GitHub-Login: huwaireb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@konradmalik @ahmedelgabri The build-failure reported in this issue seems to be unrelated to the recent swift breakage on Darwin. Where swift-dependent packages like mpv are currently broken on Darwin.

I suggest opening a separate issue to track mpv's build-failure due to swift on Darwin. 
There is an open-issue for the swift build failure at #320900.
