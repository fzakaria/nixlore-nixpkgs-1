From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeFontsConf: accept 'includes'
Date: Wed, 07 Aug 2024 13:11:02 +0000
Message-ID: <324516.c2273440015@nixpkgs.nixlore.dev>
In-Reply-To: <324516@nixpkgs.nixlore.dev>
References: <324516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324516#issuecomment-2273440015
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does work with my playwright config though, which is sensitive to fontconfig changes and it looks logical to me.
I have trouble finding reviewers so I'll merge as is. I am no expert in fontconfig so in case this was not as sensible I thought it was, feel free to revert or let me know so I can fix it.
