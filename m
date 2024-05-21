From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to skip/ignore a unit test failure
Date: Tue, 21 May 2024 22:51:02 +0000
Message-ID: <313437.c2123558454@nixpkgs.nixlore.dev>
In-Reply-To: <313437@nixpkgs.nixlore.dev>
References: <313437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313437#issuecomment-2123558454
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `doCheck = false` on all relevant derivations should do the trick
