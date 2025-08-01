From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/console: console font overriden by later boot process
Date: Fri, 01 Aug 2025 19:22:15 +0000
Message-ID: <413128.c3145550316@nixpkgs.nixlore.dev>
In-Reply-To: <413128@nixpkgs.nixlore.dev>
References: <413128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413128#issuecomment-3145550316
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If booting the kernel with `nomodeset` the font is preserved, so it must be reset during mode setting. Strangely the console colors are preserved.
