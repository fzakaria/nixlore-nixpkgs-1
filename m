From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] php84: init at 8.4.0alpha1
Date: Sat, 10 Aug 2024 21:51:44 +0000
Message-ID: <324831.c2282286071@nixpkgs.nixlore.dev>
In-Reply-To: <324831@nixpkgs.nixlore.dev>
References: <324831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324831#issuecomment-2282286071
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMAP and pspell extensions were dropped from source in favour of PECL, so I switched them to that. pspell builds fine with all PHP versions in Nixpkgs but imap does not build with 8.1 or 8.2 so I kept the vendored ext for them.
