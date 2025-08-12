From: "kescherCode" <kescherCode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Drop kbrequest.target symlink
Date: Tue, 12 Aug 2025 16:43:40 +0000
Message-ID: <419015.c3180178424@nixpkgs.nixlore.dev>
In-Reply-To: <419015@nixpkgs.nixlore.dev>
References: <419015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419015#issuecomment-3180178424
X-GitHub-Login: kescherCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy Honestly, a lot of users *will* expect e.g. the `ctrl-alt-del.target` to be set to something by default—for instance, reboot.target. So, perhaps a complete removal without new defaults 

Still, the current symlinks can't easily be overridden, so I agree the approach must change, and I also agree with kbrequest possibly needing to disappear completely.

I'm ready to adjust this PR to whatever is needed, as long as kbrequest.target disappears :D
