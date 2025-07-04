From: "keegancsmith" <keegancsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amp-cli: fix entry point
Date: Fri, 04 Jul 2025 08:20:59 +0000
Message-ID: <422075.c3034946157@nixpkgs.nixlore.dev>
In-Reply-To: <422075@nixpkgs.nixlore.dev>
References: <422075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422075#issuecomment-3034946157
X-GitHub-Login: keegancsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The auto-updater runs amp --version. For each auto update PR I manually test as well. So something funky is going on somewhere, but given the amp --version check works in CI it makes me very confused. However, I am never surprised when weird things go on when javascript build tooling is involved :)
