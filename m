From: "ilsubyeega" <ilsubyeega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications are slow in Plasma
Date: Mon, 16 Mar 2026 09:06:50 +0000
Message-ID: <363068.c4066143375@nixpkgs.nixlore.dev>
In-Reply-To: <363068@nixpkgs.nixlore.dev>
References: <363068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363068#issuecomment-4066143375
X-GitHub-Login: ilsubyeega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i believe dedupe wont give great performance but noticable for some users, it still scans each directories(resources etc), still no idea what approach would really work at all. 

this could be fixed in nixpkgs side(do symlink farming, or explicitly set symlinked resources path each wrapper), but 90% sure qt/upstream can improve their strategy to figure out where plugin and resources are.
