From: "GoldsteinE" <GoldsteinE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: typst: datetime.today() always return 1980-01-01
Date: Wed, 15 Jan 2025 21:00:18 +0000
Message-ID: <374125.c2593924532@nixpkgs.nixlore.dev>
In-Reply-To: <374125@nixpkgs.nixlore.dev>
References: <374125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374125#issuecomment-2593924532
X-GitHub-Login: GoldsteinE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `unset SOURCE_DATE_EPOCH` makes Typst output the current date for me.
