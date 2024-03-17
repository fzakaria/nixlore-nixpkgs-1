From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Sun, 17 Mar 2024 00:34:10 +0000
Message-ID: <264621.c2002207080@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#issuecomment-2002207080
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah OK, should this work for any programs that are dependent on intel media driver or media sdk as well? I did see that there was mention of it having backwards compat so it would.

In addition, I assume that it will use the same entry point as the older intel media driver and sdk, so `LIBVA_DRIVER_NAME = "iHD"` should still be used?
