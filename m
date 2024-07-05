From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.kde-cli-tools: install a symlink to kdesu in bin
Date: Fri, 05 Jul 2024 10:09:45 +0000
Message-ID: <324779.c2210598826@nixpkgs.nixlore.dev>
In-Reply-To: <324779@nixpkgs.nixlore.dev>
References: <324779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324779#issuecomment-2210598826
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes no sense because kdesu is not SUID anyway. Why do you need this?
