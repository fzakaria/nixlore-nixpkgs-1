From: "da-luce" <da-luce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astroterm: init at 1.0.4, maintainers: add da-luce
Date: Tue, 14 Jan 2025 19:00:33 +0000
Message-ID: <373316.c2590886633@nixpkgs.nixlore.dev>
In-Reply-To: <373316@nixpkgs.nixlore.dev>
References: <373316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373316#issuecomment-2590886633
X-GitHub-Login: da-luce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst I suspect the local implementation not be including the header correctly. Will update once fixed.

I would test locally but I'm unable to reproduce on WSL. Windows uses the local implementation but MSVC doesn't complain about implicit declarations.

Update: issue may have been that certain definitions were missing as described [here](https://stackoverflow.com/questions/15334558/compiler-gets-warnings-when-using-strptime-function-c)
