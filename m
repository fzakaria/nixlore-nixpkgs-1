From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: fix systemd-boot security warnings
Date: Mon, 08 Apr 2024 20:26:59 +0000
Message-ID: <300673.r1987348922@nixpkgs.nixlore.dev>
In-Reply-To: <300673@nixpkgs.nixlore.dev>
References: <300673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300673#pullrequestreview-1987348922
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I like this fix. I think it could be argued that we should be preserving *any* mount options that the user set when they mounted *any* file system, but that's a much more difficult feature (since a lot of the mount options you get from the mount table are automatic ones). So I think using this as a starting point is a good idea.

Reviewed-by: ElvishJerricco <ElvishJerricco@users.noreply.github.com>
