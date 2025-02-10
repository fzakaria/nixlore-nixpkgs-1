From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cloudflare-warp: Couldn't register callback via update-desktop-database: No such file or directory (os error 2)
Date: Mon, 10 Feb 2025 23:34:56 +0000
Message-ID: <375347.c2649494117@nixpkgs.nixlore.dev>
In-Reply-To: <375347@nixpkgs.nixlore.dev>
References: <375347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375347#issuecomment-2649494117
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you're running some sort of bare-bones wm? We could include `desktop-file-utils` in `nativeBuildInputs` for `cloudflare-warp` to make sure it's available.
