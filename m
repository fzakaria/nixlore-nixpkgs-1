From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using SDDM with custom themes
Date: Thu, 07 Mar 2024 06:21:30 +0000
Message-ID: <292761.c1982529786@nixpkgs.nixlore.dev>
In-Reply-To: <292761@nixpkgs.nixlore.dev>
References: <292761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292761#issuecomment-1982529786
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was stuck after updating to Plasma6 today at the login screen. This is the fallback in the screenshot. I had the same error: `The theme at "/usr/share/sddm/themes/Utterly-Nord" requires missing "/usr/bin/sddm-greeter" . Using fallback theme.`
> 
> I resolved it by creating a new user, logging in and changing the sddm theme to the default one. Now im back up and running.

I'm on a freshly installed computer (it never was on plasma 5) and I'm not sure why creating a new user would work on my case ? I can give it a try.
