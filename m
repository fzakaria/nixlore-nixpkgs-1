From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next-24.11] curl: apply eventfd free patch
Date: Tue, 14 Jan 2025 11:10:19 +0000
Message-ID: <373688.c2589635900@nixpkgs.nixlore.dev>
In-Reply-To: <373688@nixpkgs.nixlore.dev>
References: <373688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373688#issuecomment-2589635900
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

staging-next-24.11 is empty right now.  I don't expect we'd want to build only this change by itself, so `staging-24.11` will be the best target.  Anyway, this isn't a correct nixpkgs backport and it's generally better to let it happen automatically by a GitHub label.
