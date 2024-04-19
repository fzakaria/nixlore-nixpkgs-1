From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant component openweathermap fails to set up
Date: Fri, 19 Apr 2024 07:12:50 +0000
Message-ID: <305243.c2065901474@nixpkgs.nixlore.dev>
In-Reply-To: <305243@nixpkgs.nixlore.dev>
References: <305243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305243#issuecomment-2065901474
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix is to add `setuptools` to pyowm's dependencies.
