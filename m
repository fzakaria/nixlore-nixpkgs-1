From: "Darkflicker" <Darkflicker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.rsyncd.port` doesn't change the port
Date: Sat, 18 May 2024 17:50:13 +0000
Message-ID: <304293.c2118900064@nixpkgs.nixlore.dev>
In-Reply-To: <304293@nixpkgs.nixlore.dev>
References: <304293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304293#issuecomment-2118900064
X-GitHub-Login: Darkflicker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I can confirm that it works as expected when `[global]` is omitted as mentioned by @xzfc. @aanderse this is not an upstream bug, rather, the manpage quoted by @ehmry is wrong. The ini file generation needs fixing. Maybe we could implement @xzfc's fix?
