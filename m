From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-utils: allow hash to be used in mktplcRef
Date: Fri, 19 Apr 2024 10:32:03 +0000
Message-ID: <301936.c2066292723@nixpkgs.nixlore.dev>
In-Reply-To: <301936@nixpkgs.nixlore.dev>
References: <301936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301936#issuecomment-2066292723
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs to be backported because it will lead to backport failures for all extensions (e.g. https://github.com/NixOS/nixpkgs/pull/305044#issuecomment-2063903432).
