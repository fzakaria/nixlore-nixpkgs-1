From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.lunar-calendar: ImportError: lunarcal: could not load Lunar Calendar back-end: No JS module 'ChineseCalendar' found in search path
Date: Fri, 16 Feb 2024 15:45:45 +0000
Message-ID: <287274.c1948673781@nixpkgs.nixlore.dev>
In-Reply-To: <287274@nixpkgs.nixlore.dev>
References: <287274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287274#issuecomment-1948673781
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to find out how/where exactly the extension expects that code and then add it in the install phase. Given that this library appears to put JavaScript into `.local/share/ChineseCalendar`, you will probably have to choose another location and patch the extension accordingly.
