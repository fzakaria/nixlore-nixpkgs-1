From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Wed, 05 Mar 2025 20:30:40 +0000
Message-ID: <387072.c2701997327@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-2701997327
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> some policies like the firefox forks security response for example are unwritten

Not only downstream Firefox forks, AFAIK downstream custom kernels are not accepted, mainly because of their unmaintainability and low usage, which doesn't justify the huge cost of their builds. 

I have frankly seen quiet a few PRs, author acting in good faith not knowing this "implicit" acceptance criteria for these packages, only to be hit with a rejection. It's time we document these rules for real.
