From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: actually fix longstanding bug in lua envHook causing relative module imports to stop working
Date: Mon, 01 Apr 2024 17:42:52 +0000
Message-ID: <295012.c2030230767@nixpkgs.nixlore.dev>
In-Reply-To: <295012@nixpkgs.nixlore.dev>
References: <295012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295012#issuecomment-2030230767
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, reverting that PR fixed the regression for me.  Anyway, it's discussed there.
