From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc-reveng: init at 3.0.6
Date: Mon, 20 Jan 2025 23:44:17 +0000
Message-ID: <375220.c2603369248@nixpkgs.nixlore.dev>
In-Reply-To: <375220@nixpkgs.nixlore.dev>
References: <375220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375220#issuecomment-2603369248
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll probably have to patch the makefile to set the compiler to $CC instead of hardcoding GCC.
