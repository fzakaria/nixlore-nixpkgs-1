From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.pythonRuntimeDepsCheckHook: skip empty specifiers
Date: Tue, 02 Apr 2024 13:20:04 +0000
Message-ID: <298086.c2032024567@nixpkgs.nixlore.dev>
In-Reply-To: <298086@nixpkgs.nixlore.dev>
References: <298086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298086#issuecomment-2032024567
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, funnily this broke the `limits` python package at the `pythonRuntimeDepsCheck` stage, as it wants `packaging < 24`
