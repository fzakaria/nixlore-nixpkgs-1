From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set home directory parent tree permissions to 0755
Date: Tue, 09 Jul 2024 21:54:08 +0000
Message-ID: <324618.c2218796449@nixpkgs.nixlore.dev>
In-Reply-To: <324618@nixpkgs.nixlore.dev>
References: <324618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324618#issuecomment-2218796449
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I understand, if `/home/` exists already and has good permissions, nothing is done, so the option won't provide e.g. rollbacks anyway (and then its benefits over `chmod` are reduced)
