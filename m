From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice-qt doesn't start
Date: Tue, 27 Feb 2024 09:05:27 +0000
Message-ID: <291571.c1966084237@nixpkgs.nixlore.dev>
In-Reply-To: <291571@nixpkgs.nixlore.dev>
References: <291571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291571#issuecomment-1966084237
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The standard stuff I would advise for debugging such things is probably a) same user but a different DE, maybe even something minimalistic (WM not a complete DE), b) maybe look carefully at the full output above the complaint about rr, c) if the above doesn't help at all there is always strace to see where it looks for stuff…
