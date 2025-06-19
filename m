From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchtor: init
Date: Thu, 19 Jun 2025 11:51:02 +0000
Message-ID: <414912.c2987809045@nixpkgs.nixlore.dev>
In-Reply-To: <414912@nixpkgs.nixlore.dev>
References: <414912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414912#issuecomment-2987809045
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it make more sense to extend existing fetchers to recognize the `http://....onion` scheme?

Current solution does seem hacky and does not extend to fetchpatch, etc.
