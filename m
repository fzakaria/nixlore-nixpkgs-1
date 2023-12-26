From: "YHNdnzj" <YHNdnzj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hibernation not being automatic using a swap file
Date: Tue, 26 Dec 2023 12:50:10 +0000
Message-ID: <276374.c1869525414@nixpkgs.nixlore.dev>
In-Reply-To: <276374@nixpkgs.nixlore.dev>
References: <276374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276374#issuecomment-1869525414
X-GitHub-Login: YHNdnzj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sounds like a systemd issue that was fixed in v255

To clarify: The newly-added support was for _automatically_ detecting the swapfile offset on btrfs. Manually setting `resume=` and `resume_offset=` kernel parameters should work regardless of the version of systemd.
