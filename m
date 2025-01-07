From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zizmor`: spurious link to/dependency on `openssl`
Date: Tue, 07 Jan 2025 22:55:55 +0000
Message-ID: <371940.c2576381867@nixpkgs.nixlore.dev>
In-Reply-To: <371940@nixpkgs.nixlore.dev>
References: <371940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371940#issuecomment-2576381867
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for noticing and opening an issue. It was needed when I first packaged zizmor in dc043f86c77f1fa3ad81494316f1e95997192829 and it seems I missed the move to rustls in https://github.com/woodruffw/zizmor/commit/0abccb48be3a81019d5b778247863d32d8a5d165, opening a PR to drop `openssl`.

Thanks for publishing `zizmor`!
