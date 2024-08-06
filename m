From: "Th1nkK1D" <Th1nkK1D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zed Editor package can't use language servers
Date: Tue, 06 Aug 2024 09:43:03 +0000
Message-ID: <309662.c2270850548@nixpkgs.nixlore.dev>
In-Reply-To: <309662@nixpkgs.nixlore.dev>
References: <309662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309662#issuecomment-2270850548
X-GitHub-Login: Th1nkK1D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd recommend leaving a thumbs up at [zed-industries/zed#4977](https://github.com/zed-industries/zed/issues/4977)

Look like they add direnv support in `v0.147.0-pre` according to the [changelog](https://github.com/zed-industries/zed/releases/tag/v0.147.0-pre)

> Improved the environment-variable detection when running tasks so that tasks can now access environment variables as if the task had been spawned in a terminal that cded into a project directory. That means environment variables set by direnv/asdf/mise and other tools are now picked up

Waiting for the stable release. I'm not sure if it can solve our issues, we might need to wait for https://github.com/zed-industries/zed/issues/4978 as well.
