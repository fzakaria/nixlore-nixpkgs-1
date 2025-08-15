From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrpp: 1.1.0 -> 1.2.1
Date: Fri, 15 Aug 2025 13:42:15 +0000
Message-ID: <420930.c3191531516@nixpkgs.nixlore.dev>
In-Reply-To: <420930@nixpkgs.nixlore.dev>
References: <420930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420930#issuecomment-3191531516
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sikmir I found two issues in the upstream repo talking about crashes on MacOS: [AlexandreRouma/SDRPlusPlus#1558](https://github.com/AlexandreRouma/SDRPlusPlus/issues/1558) [AlexandreRouma/SDRPlusPlus#1600](https://github.com/AlexandreRouma/SDRPlusPlus/issues/1600) . Both were closed with the dev claiming the issues came from dependencies and not sdrpp itself. I don't know if it is still an issue (I don't have a mac).
> 
> Both show the same `Cocoa: Regular windows do not have icons on macOS` error in the logs, but I also don't know if this is even the relevant error.

I have no idea how to fix it, so I'm fine with marking as broken on darwin.
