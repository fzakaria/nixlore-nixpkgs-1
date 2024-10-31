From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wooting-udev-rules: add rules for Wooting 80HE
Date: Thu, 31 Oct 2024 18:20:51 +0000
Message-ID: <344009.c2450548261@nixpkgs.nixlore.dev>
In-Reply-To: <344009@nixpkgs.nixlore.dev>
References: <344009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344009#issuecomment-2450548261
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IanHollow

> @justinas I noticed that these changes did not seem to work for me. Have go the wootility to detect your wooting 80he. If so how did you get it to work. I have tried chromium and the wootility app which both have failed for me.

Did you also make sure to add your user to the "input" group?

I can confirm that the similar changes from my PR do in fact work with the 80HE and allow full configuration from chrome with wootility v5 web app.
