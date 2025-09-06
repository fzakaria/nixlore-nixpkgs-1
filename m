From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/refind: init module
Date: Sat, 06 Sep 2025 06:52:01 +0000
Message-ID: <414394.r3191647981@nixpkgs.nixlore.dev>
In-Reply-To: <414394@nixpkgs.nixlore.dev>
References: <414394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414394#pullrequestreview-3191647981
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, this much is enough for initial implementations. Subsequent PRs can "refine" it a bit further.

Also note:

https://github.com/GrandtheUK/refind-nix

which directly uses the `refind-install` script, which I think we should use at some point.

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
