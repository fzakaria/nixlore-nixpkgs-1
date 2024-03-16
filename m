From: "mogery" <mogery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daytona-bin: init at 0.9.0
Date: Sat, 16 Mar 2024 10:49:09 +0000
Message-ID: <293826.c2001946629@nixpkgs.nixlore.dev>
In-Reply-To: <293826@nixpkgs.nixlore.dev>
References: <293826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293826#issuecomment-2001946629
X-GitHub-Login: mogery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you mind making a demo or write a bit of documentation on how to use it?

Bit busy right now, but will do it ASAP.

> Also, where is coming from `daytona_config` in here?

[CLI creates it to set up SSH tunnels to the containers.](https://github.com/daytonaio/daytona/blob/56ba507e67226a092f251ca00cfd618c147b1326/cmd/daytona/config/ssh_file.go#L17-L67)
