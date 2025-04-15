From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bcachefs-tools (with fuseSupport enabled)
Date: Tue, 15 Apr 2025 06:22:42 +0000
Message-ID: <396220.c2803947251@nixpkgs.nixlore.dev>
In-Reply-To: <396220@nixpkgs.nixlore.dev>
References: <396220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396220#issuecomment-2803947251
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the real bug is that we have a `fuseSupport` flag at all. `bcachefs-tools` doesn't actually have fuse working at all.
