From: "aidanmaney" <aidanmaney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamescope cannot be used to launch Steam games
Date: Thu, 31 Oct 2024 07:46:33 +0000
Message-ID: <351516.c2449243552@nixpkgs.nixlore.dev>
In-Reply-To: <351516@nixpkgs.nixlore.dev>
References: <351516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351516#issuecomment-2449243552
X-GitHub-Login: aidanmaney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's... weird. And this is all of the logs from Steam+gamescope? Does the game process start at all?

It says something like `Adding process 11748 for gameID 1422450` which I can see in activity monitor as `.gamescope-wrap` with the same process id — is that what you mean?

Edit: Yes those are all the logs I get from running `steam` from my terminal (the ones above).
