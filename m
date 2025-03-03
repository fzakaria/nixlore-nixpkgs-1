From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.plugins: add several plugins
Date: Mon, 03 Mar 2025 14:10:08 +0000
Message-ID: <352979.c2694524808@nixpkgs.nixlore.dev>
In-Reply-To: <352979@nixpkgs.nixlore.dev>
References: <352979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352979#issuecomment-2694524808
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leona-ya is it possible to backport this or should a backport of adding plugins not be done?
It breaks the automatic backport, e.g. in https://github.com/NixOS/nixpkgs/pull/381402#issuecomment-2660952630
I stumbled across the commit introduced with this PR while trying to perform a manual backport.
