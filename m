From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: use default configure script on windows
Date: Fri, 03 Jan 2025 23:15:33 +0000
Message-ID: <366922.c2569923616@nixpkgs.nixlore.dev>
In-Reply-To: <366922@nixpkgs.nixlore.dev>
References: <366922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366922#issuecomment-2569923616
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't seem like I can avoid a rebuild on other platforms, as patches will now be an empty list, `dontConfigure` is unset, etc.
