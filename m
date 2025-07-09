From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zapzap: ZapZap 6.0.1.8 still crashes on start
Date: Wed, 09 Jul 2025 17:24:21 +0000
Message-ID: <423107.c3053433152@nixpkgs.nixlore.dev>
In-Reply-To: <423107@nixpkgs.nixlore.dev>
References: <423107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423107#issuecomment-3053433152
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please try to run zapzap with : `QT_QPA_PLATFORM=xcb zapzap` to see if forcing x11 help him ?
Can you also confirm that you have xwayland running on your system? (pgrep xwayland)
