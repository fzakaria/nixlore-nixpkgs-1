From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: aacgain: autoreconf: error: 'configure.ac' is required
Date: Thu, 14 Dec 2023 14:52:26 +0000
Message-ID: <273907.c1855994760@nixpkgs.nixlore.dev>
In-Reply-To: <273907@nixpkgs.nixlore.dev>
References: <273907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273907#issuecomment-1855994760
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By observing the aacgain's Nix expression, I think it'd be ideal to make it link to the "system"'s `faad2` and `mp4v2` libraries. Regarding beets, it still supports using aacgain, both in the unstable and stable flavors. If you won't be able to fix the issue and you'd mark it as broken or something, we'll get along without it, I'd only ask you to notify us so we could propose something in the same PR marking it as broken.
