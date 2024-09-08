From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: validate system.stateVersion
Date: Sun, 08 Sep 2024 11:43:33 +0000
Message-ID: <317858.c2336653623@nixpkgs.nixlore.dev>
In-Reply-To: <317858@nixpkgs.nixlore.dev>
References: <317858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317858#issuecomment-2336653623
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, is there a reason for the complex validation logic in this PR rather than just having an `enum` of all the releases? I guess we might not have a list of all release versions anywhere, but it seems like it might be good to anyway.
