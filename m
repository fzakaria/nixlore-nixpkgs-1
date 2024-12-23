From: "DavidTruby" <DavidTruby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: remove dead patch causing failures on BSDs
Date: Mon, 23 Dec 2024 14:26:47 +0000
Message-ID: <360044.c2559805217@nixpkgs.nixlore.dev>
In-Reply-To: <360044@nixpkgs.nixlore.dev>
References: <360044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360044#issuecomment-2559805217
X-GitHub-Login: DavidTruby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if this can be reverted and re-merged onto staging instead, if there's nothing we can do to get gettext onto master faster? pkgsLLVM is still broken on Linux because of this
