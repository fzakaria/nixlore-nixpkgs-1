From: "davychhouk" <davychhouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hyprpaper suddently not working after rebuild switch
Date: Sun, 22 Dec 2024 16:54:12 +0000
Message-ID: <367385.c2558517636@nixpkgs.nixlore.dev>
In-Reply-To: <367385@nixpkgs.nixlore.dev>
References: <367385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367385#issuecomment-2558517636
X-GitHub-Login: davychhouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably cause by enabling splash.
If you disable splash, it should work.

It has been reported here: https://github.com/hyprwm/hyprpaper/issues/225
