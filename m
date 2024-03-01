From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: expose boot entries
Date: Fri, 01 Mar 2024 13:36:00 +0000
Message-ID: <292357.c1973218270@nixpkgs.nixlore.dev>
In-Reply-To: <292357@nixpkgs.nixlore.dev>
References: <292357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292357#issuecomment-1973218270
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there should be more customization for the module.

Option wishlist so far (if you are okay with these ideas, I can try to make PRs):
- [ ] Disable refind
- [ ] systemd-boot support
- [ ] persistent storage support (auto resizing, maybe something like in `sd-image`?)
