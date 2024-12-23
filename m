From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notion-app: init at 4.2.0
Date: Mon, 23 Dec 2024 15:03:24 +0000
Message-ID: <367650.c2559864537@nixpkgs.nixlore.dev>
In-Reply-To: <367650@nixpkgs.nixlore.dev>
References: <367650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367650#issuecomment-2559864537
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lucasew I don't use notion in Linux, so the `passthru.updateScript` for create linux js patch may not works well if not tested (because we should modify uglified js dist to patch linux support, and uglified js function names and variable names may change between two version of notion dist). Maybe we can wait to someone who using notion in Linux to add support to it.
