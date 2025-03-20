From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/h2o: enable HTTP/3 via QUIC
Date: Thu, 20 Mar 2025 15:27:33 +0000
Message-ID: <388953.c2740851248@nixpkgs.nixlore.dev>
In-Reply-To: <388953@nixpkgs.nixlore.dev>
References: <388953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388953#issuecomment-2740851248
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank Seems a bit naïve in decrementing the counter. The increment is nice, but there is a lot of nuance missing. For instance, I got an in-person a-ok which didn’t take place on this platform. Rebases change the hashes, but make sure the branch is up to date—especially if there is a conflict. I don’t feel comfortable trying to drag folks back on this platform just for a fresher copy of the base. The bigger picture issue tho I think is that reviews & merges happen slower than anyone would like which causes things to go stale. Part of the point of adding the tag is to encourage folks to merge. Some of my patches aren’t a huge deal & are easy to override—others are not. For instance #385040 I am using this as my Nixpkgs pin since it is easier to just have all the code, but that means I want to rebase to keep my system fresh.
