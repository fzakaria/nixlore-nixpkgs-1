From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i18n: versioned locale archive does not contain user-specified locales
Date: Thu, 08 May 2025 21:07:21 +0000
Message-ID: <395172.c2864312771@nixpkgs.nixlore.dev>
In-Reply-To: <395172@nixpkgs.nixlore.dev>
References: <395172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395172#issuecomment-2864312771
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must also mention that I only seem to be able to achieve this when logging into GNOME. Logging onto a TTY, there is no `LOCALE_ARCHIVE_2_27` variable, and this bug does not exist there.
