From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome.gnome-software: Failed to download screenshot
Date: Mon, 29 Jul 2024 20:56:55 +0000
Message-ID: <330932.c2256952250@nixpkgs.nixlore.dev>
In-Reply-To: <330932@nixpkgs.nixlore.dev>
References: <330932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330932#issuecomment-2256952250
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should have been fixed by #324559

It seems it is, but when I tried opening from master it seems that it keeps running in the background so it hit the previous session. Killing with kill and running again fixed the issue.
