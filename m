From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unityhub: drop 2019 support to fix build, 3.12.1 -> 3.13.1
Date: Sun, 03 Aug 2025 20:50:16 +0000
Message-ID: <422785.c3148690373@nixpkgs.nixlore.dev>
In-Reply-To: <422785@nixpkgs.nixlore.dev>
References: <422785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422785#issuecomment-3148690373
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PassiveLemon that seems to be due to the libxml change, I've given up and just overrided the package to use the old version for now, before staging is merged into master.
