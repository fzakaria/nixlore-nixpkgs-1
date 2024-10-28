From: "Cadair" <Cadair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nheko shows blank window
Date: Mon, 28 Oct 2024 10:16:15 +0000
Message-ID: <333009.c2441156802@nixpkgs.nixlore.dev>
In-Reply-To: <333009@nixpkgs.nixlore.dev>
References: <333009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333009#issuecomment-2441156802
X-GitHub-Login: Cadair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this problem, the value of `QT_STYLE_OVERRIDE` didn't have any effect from me, but the issue for me (with nhkeo from unstable) was changing from plasma5 to plasma6 broke it.
