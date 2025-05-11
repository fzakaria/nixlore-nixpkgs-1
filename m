From: "AppleGamer22" <AppleGamer22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter329: Unable to build apk
Date: Sun, 11 May 2025 07:43:50 +0000
Message-ID: <395096.c2869610852@nixpkgs.nixlore.dev>
In-Reply-To: <395096@nixpkgs.nixlore.dev>
References: <395096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395096#issuecomment-2869610852
X-GitHub-Login: AppleGamer22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that @jackwilsdon's patch and @maximoffua's suggestion to set the Gradle wrapper's version to 8.8 resolved this issue for my Flutter project's build for Android. I applied the patch on the Flutter package from the `unstable` channel.
