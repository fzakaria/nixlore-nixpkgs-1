From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma6 plasmashell: task manager icons break with nixos rebuild
Date: Sat, 31 May 2025 15:34:10 +0000
Message-ID: <322023.c2925335585@nixpkgs.nixlore.dev>
In-Reply-To: <322023@nixpkgs.nixlore.dev>
References: <322023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322023#issuecomment-2925335585
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is that this would have to be addressed within Plasma and there is little NixOS can do (apart from applying a custom patch).  I submitted a bug report to KDE Plasma: https://bugs.kde.org/show_bug.cgi?id=505066
