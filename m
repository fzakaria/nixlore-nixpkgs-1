From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/network-interfaces: wakeOnLan: error: cannot coerce a list to a string: [ "magic" ]
Date: Tue, 08 Jul 2025 10:41:37 +0000
Message-ID: <423402.c3048357131@nixpkgs.nixlore.dev>
In-Reply-To: <423402@nixpkgs.nixlore.dev>
References: <423402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423402#issuecomment-3048357131
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report. The option type is astounding.

Note that if you are running into this, I assume you are using `useNetworkd`? The interface is quietly incomplete in some cases like this, and you did not have a wake-on-lan setting up until now.
