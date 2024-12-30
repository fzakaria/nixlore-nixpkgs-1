From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cook-framework: use tag in src, add updater
Date: Mon, 30 Dec 2024 02:03:00 +0000
Message-ID: <368237.c2564951468@nixpkgs.nixlore.dev>
In-Reply-To: <368237@nixpkgs.nixlore.dev>
References: <368237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368237#issuecomment-2564951468
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

src.name is the proper way to set sourceRoot: it is not guaranteed that the src derivation's output name is "source", so we shouldn't hard code it.
