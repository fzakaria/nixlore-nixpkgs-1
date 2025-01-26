From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb-ce-8.0.4: Did not find version 8.0.4 in the output of the command
Date: Sun, 26 Jan 2025 22:06:07 +0000
Message-ID: <377016.c2614609540@nixpkgs.nixlore.dev>
In-Reply-To: <377016@nixpkgs.nixlore.dev>
References: <377016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377016#issuecomment-2614609540
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@niklaskorz](https://github.com/niklaskorz) Can you have a quick look at this?

Indeed the version install check fails on Linux, I tested the initial PR on Linux but only tested the install check on aarch64-darwin at the end. Still looking into it.
