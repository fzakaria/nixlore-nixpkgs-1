From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart-mail: 0.11.8 -> 0.12.2
Date: Tue, 27 May 2025 18:45:50 +0000
Message-ID: <409178.c2913578992@nixpkgs.nixlore.dev>
In-Reply-To: <409178@nixpkgs.nixlore.dev>
References: <409178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409178#issuecomment-2913578992
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> upstream systemd service changed the user to `stalwart` instant of `stalwart-mail` so user is not found [stalwartlabs/stalwart@`9cf2863`/resources/systemd/stalwart-mail.service#L16](https://github.com/stalwartlabs/stalwart/blob/9cf2863a8e39bf6f386f17597849d8e842a7d137/resources/systemd/stalwart-mail.service#L16)
> 
> Ether override that or change the modules file, not sure about migration

Let's override it for now, migration won't be possible automatically so we'd probably have to select this based on stateVersion. I'm assuming there will be more breaking changes until stalwart 1.x so it might be a good idea to wait and do all of these breaking changes in one go.
