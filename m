From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: Tries to stop transient mount units
Date: Mon, 23 Sep 2024 14:53:56 +0000
Message-ID: <343975.c2368531600@nixpkgs.nixlore.dev>
In-Reply-To: <343975@nixpkgs.nixlore.dev>
References: <343975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343975#issuecomment-2368531600
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't tell if anything but mount units are affected by this. Maybe the code checks for other types of units, if those files actually exists.
