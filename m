From: "fynn-kropp" <fynn-kropp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing Plasma Browser Integration does not add its native messaging hosts to the ./mozilla/native-messaging-hosts directory
Date: Wed, 30 Oct 2024 16:27:22 +0000
Message-ID: <352248.c2447727066@nixpkgs.nixlore.dev>
In-Reply-To: <352248@nixpkgs.nixlore.dev>
References: <352248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352248#issuecomment-2447727066
X-GitHub-Login: fynn-kropp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, sorry it took so long. I fully uninstalled Firefox, upgraded to NixOS unstable and reinstalled Firefox. As far as I can tell, it does indeed work. Although interestingly, there is still no `org.kde.plasma.browser_integration.json` in `~.mozilla/native-messaging-hosts`. Since it works anyway, I assume there's some symlinking going on that didn't work in the stable version? Either way, it's definitely fixed on the unstable branch.
