From: "sector1209" <sector1209@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Davis default configuration doesn't typecheck / nginx config can't be disabled
Date: Thu, 06 Mar 2025 13:16:20 +0000
Message-ID: <317303.c2703826258@nixpkgs.nixlore.dev>
In-Reply-To: <317303@nixpkgs.nixlore.dev>
References: <317303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317303#issuecomment-2703826258
X-GitHub-Login: sector1209
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm having both the issues mentioned above, abundant 500 errors on any redirect + no logs to be found.

Oops never mind, my issue was down to an empty string in services.davis.mail.dsn >_< (thanks a million for your config @TheConfuZzledDude )
