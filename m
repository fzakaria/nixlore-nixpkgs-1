From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.radian: 0.6.8 -> 0.6.12
Date: Wed, 24 Apr 2024 13:48:50 +0000
Message-ID: <290779.c2074997412@nixpkgs.nixlore.dev>
In-Reply-To: <290779@nixpkgs.nixlore.dev>
References: <290779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290779#issuecomment-2074997412
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aman9das You can setup radian wrapper the same way as you setup rWrapper. Just change it to `rpkgs = radianWrapper.override {` and you can use the same solution you're using right now.
