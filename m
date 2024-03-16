From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daytona-bin: init at 0.9.0
Date: Sat, 16 Mar 2024 10:46:43 +0000
Message-ID: <293826.c2001946108@nixpkgs.nixlore.dev>
In-Reply-To: <293826@nixpkgs.nixlore.dev>
References: <293826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293826#issuecomment-2001946108
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, I haven't tried to make Daytona + Docker work on NixOS. I don't actually use it like that on local, I just use the CLI on Nix with the profile of an Ubuntu VM I've set up that runs the Daytona server.

Do you mind making a demo or write a bit of documentation on how to use it?

> programs.ssh.includes = [ "daytona_config" ];

Also, where is coming from `daytona_config` in here?
