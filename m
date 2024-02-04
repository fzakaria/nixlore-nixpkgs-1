From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error on setting keymap as "in" for India
Date: Sun, 04 Feb 2024 13:01:54 +0000
Message-ID: <286281.c1925741555@nixpkgs.nixlore.dev>
In-Reply-To: <286281@nixpkgs.nixlore.dev>
References: <286281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286281#issuecomment-1925741555
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is related to the fact that `in` belongs to the X11 keymap was the code above is for console (text-only environment).
