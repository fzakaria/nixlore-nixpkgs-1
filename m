From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamescope cannot be used to launch Steam games
Date: Tue, 10 Nov 2026 06:46:56 +0000
Message-ID: <351516.c6760995034@nixpkgs.nixlore.dev>
In-Reply-To: <351516@nixpkgs.nixlore.dev>
References: <351516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351516#issuecomment-6760995034
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not all wrappers hard fail when they can't obtain the required privileges. Ideally gamescope would just use rtkit or something to give itself higher priority, which also works across sandboxes. Honestly, `capSysNice` was a mistake and should really just not exist.
