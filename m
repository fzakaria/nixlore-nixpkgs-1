From: "xxmathias" <xxmathias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using SDDM with custom themes
Date: Wed, 06 Mar 2024 17:34:50 +0000
Message-ID: <292761.c1981427700@nixpkgs.nixlore.dev>
In-Reply-To: <292761@nixpkgs.nixlore.dev>
References: <292761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292761#issuecomment-1981427700
X-GitHub-Login: xxmathias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![PXL_20240306_153053979 MP](https://github.com/NixOS/nixpkgs/assets/91656114/c53eaa59-aaaf-4ea8-a118-9ec98a270a69)

I was stuck after updating to Plasma6 today at the login screen. This is the fallback in the screenshot. I had the same error:  ` The theme at "/usr/share/sddm/themes/Utterly-Nord" requires missing "/usr/bin/sddm-greeter" . Using fallback theme.
`

I resolved it by creating a new user, logging in and changing the sddm theme to the default one. Now im back up and running.
