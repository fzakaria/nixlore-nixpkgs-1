From: "brookst" <brookst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gyb: crashes on startup, complains about missing python module
Date: Sat, 27 Jul 2024 11:00:44 +0000
Message-ID: <329225.c2254114275@nixpkgs.nixlore.dev>
In-Reply-To: <329225@nixpkgs.nixlore.dev>
References: <329225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329225#issuecomment-2254114275
X-GitHub-Login: brookst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So after a lot of fiddling around with the Google API config, I managed to get a backup started.

The solution for the 'Read-only file system' error is to always explicitly specify the config directory with `--config-folder` and an appropriate path.

I'm not sure what makes gyb work when installed as a system package, but perhaps that will work for others.
