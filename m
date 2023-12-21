From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes when opened
Date: Thu, 21 Dec 2023 15:49:33 +0000
Message-ID: <275384.c1866536660@nixpkgs.nixlore.dev>
In-Reply-To: <275384@nixpkgs.nixlore.dev>
References: <275384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275384#issuecomment-1866536660
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the reason for only triggering for sddm is this explanation from #273537

> It turned out that these display managers set the XAUTHORITY environment variable to something other than $HOME/.Xauthority (/run/user/$UID/gdm/Xauthority in case of gdm, or /tmp/xauth_${random_string} in case of sddm >= 0.20),
