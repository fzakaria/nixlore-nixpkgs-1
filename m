From: "liam-murphy14" <liam-murphy14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add electron-chromedriver
Date: Wed, 28 Feb 2024 02:16:09 +0000
Message-ID: <291414.c1968064845@nixpkgs.nixlore.dev>
In-Reply-To: <291414@nixpkgs.nixlore.dev>
References: <291414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291414#issuecomment-1968064845
X-GitHub-Login: liam-murphy14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @emilylange, thanks for checking out my PR! 

To answer your question: I intend to keep `electron-chromedriver` up to date with each `chromium` release. To my understanding, the latest `electron` release should be up to date with the latest `chromium` version. This package does not rely on which `electron` version is used apart from deciding which `chromedriver` binary it downloads. To me, the thing that matters most is that it stays compatible with `chromium`. 

Let me know if you need any more info on this, happy to discuss further!
