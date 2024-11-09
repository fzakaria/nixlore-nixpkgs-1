From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: remove duplicate use of the tempAddresses parameter
Date: Sat, 09 Nov 2024 17:01:43 +0000
Message-ID: <348517.r2425511116@nixpkgs.nixlore.dev>
In-Reply-To: <348517@nixpkgs.nixlore.dev>
References: <348517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348517#pullrequestreview-2425511116
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> When I boot the server I get this error in the logs:

>   `systemd-sysctl[3450]: Couldn't write '2' to 'net/ipv6/conf/enp3s0/use_tempaddr', ignoring: No such file or directory`

That isn't an error. And I'm sure the udev rule is getting the same error but just ignoring it silently. It does the same thing, so why wouldn't it be?

I'm also still not entirely sure there isn't *some* reason it's done in both places.

There's too many unanswered questions.
