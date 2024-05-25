From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] python3Packages.shiboken6: restore backwards compatibility with 6.6
Date: Sat, 25 May 2024 13:21:07 +0000
Message-ID: <314555.c2131266347@nixpkgs.nixlore.dev>
In-Reply-To: <314555@nixpkgs.nixlore.dev>
References: <314555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314555#issuecomment-2131266347
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get `error: 'SBK_QtAudio_Error_IDX' was not declared in this scope; did you mean 'SBK_QCamera_Error_IDX'?` building pyside6 on nixos x86_64 with this.

cc @jmpunkt
