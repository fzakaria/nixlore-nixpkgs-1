From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: quodlibet-full
Date: Wed, 08 May 2024 07:23:38 +0000
Message-ID: <309588.c2099918114@nixpkgs.nixlore.dev>
In-Reply-To: <309588@nixpkgs.nixlore.dev>
References: <309588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309588#issuecomment-2099918114
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that the overlay linked by @9p4 is a quick workaround and that https://github.com/NixOS/nixpkgs/pull/308976 fixes the issue (but it causes many heavy rebuilds so I personally wouldn't apply it as an overlay).
