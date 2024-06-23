From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma6: allow null password for screen lock
Date: Sun, 23 Jun 2024 14:52:16 +0000
Message-ID: <321944.c2185020857@nixpkgs.nixlore.dev>
In-Reply-To: <321944@nixpkgs.nixlore.dev>
References: <321944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321944#issuecomment-2185020857
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I'm on 24.05 not unstable but setting  `security.pam.services.kde.allowNullPassword = true` is working for me on both passwordless and passworded accounts with plasmashell 6.0.5. Since this issue negatively affects the graphical installer maybe this should be  backported?
