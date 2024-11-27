From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use `desktopToDarwinBundle` with `libicns`
Date: Wed, 27 Nov 2024 02:51:12 +0000
Message-ID: <358719.c2502575080@nixpkgs.nixlore.dev>
In-Reply-To: <358719@nixpkgs.nixlore.dev>
References: <358719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358719#issuecomment-2502575080
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hook should just `@whatever@/bin/icnsutil`, presumably.
