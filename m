From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Locked Screen with the plasma desktop (Intel/AMD) ISO cant get unlocked
Date: Sun, 23 Jun 2024 09:53:18 +0000
Message-ID: <318782.c2184924618@nixpkgs.nixlore.dev>
In-Reply-To: <318782@nixpkgs.nixlore.dev>
References: <318782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318782#issuecomment-2184924618
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had what seems to be a similar issue with an installed system. Plasma6 autolocked an user account with no password despite lightdm allowing login.  `security.pam.services.kde.allowNullPassword = true` seems to fix the issue. Maybe it should be added to default NixOS's KDE config? Why is everyone saying it's a KDE bug?
