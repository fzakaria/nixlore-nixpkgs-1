From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kryptor: init at 4.1.0
Date: Thu, 11 Jul 2024 18:07:07 +0000
Message-ID: <326334.c2223566883@nixpkgs.nixlore.dev>
In-Reply-To: <326334@nixpkgs.nixlore.dev>
References: <326334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326334#issuecomment-2223566883
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should I use the selfcontained build?

I don't think we generally want self-contained builds in nixpkgs, since we can handle the runtime dependency using nix.  There may be other pros and cons though.
