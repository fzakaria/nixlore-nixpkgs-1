From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roomarranger: init at 10.0.1
Date: Wed, 26 Mar 2025 00:47:29 +0000
Message-ID: <384740.r2715523496@nixpkgs.nixlore.dev>
In-Reply-To: <384740@nixpkgs.nixlore.dev>
References: <384740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384740#pullrequestreview-2715523496
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff lgtm + `NIXPKGS_ALLOW_UNFREE=1 nix run github:bellackn/nixpkgs#roomarranger --impure` wfm, thanks !

Some funny GUI behavior to note : 
- ctrl+mousewheel resize the map, but also the main window (which is unexpected on a tiling WM)
- the 3D view has some transparency here and there, so my wallpaper appear in the sky and through the carpet

![image](https://github.com/user-attachments/assets/1220c422-212c-4e8d-99e7-455fba93b851)

Reviewed-by: nim65s <nim65s@users.noreply.github.com>
