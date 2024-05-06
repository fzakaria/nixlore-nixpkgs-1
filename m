From: "sedbytes" <sedbytes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi could not find the Qt platform plugin "xcb" in ""
Date: Mon, 06 May 2024 14:00:26 +0000
Message-ID: <309056.c2096088266@nixpkgs.nixlore.dev>
In-Reply-To: <309056@nixpkgs.nixlore.dev>
References: <309056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309056#issuecomment-2096088266
X-GitHub-Login: sedbytes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the response, I wasn't aware of that issue and had no idea how deep this problem really is.

I was almost about to send a PR adding in `qt5.wrapQtAppsHook` but now I guess I shouldn't. Although I'm happy I got it running locally with the wrapping.
