From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hot-resize: init
Date: Tue, 10 Dec 2024 18:35:17 +0000
Message-ID: <357523.r2493238552@nixpkgs.nixlore.dev>
In-Reply-To: <357523@nixpkgs.nixlore.dev>
References: <357523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357523#pullrequestreview-2493238552
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I question the need for such a module. Disk resizing - even if it's just expanding disks - is a dangerous operation; one that I would certainly not trust an automatic `bash` script to do.

What issue does this solve? Is this issue worth maintaining more templated `bash` that is probably not very extensible?
