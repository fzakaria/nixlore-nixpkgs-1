From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zigbee2mqtt: set StateDirectory
Date: Sun, 16 Feb 2025 16:17:55 +0000
Message-ID: <382579.c2661506142@nixpkgs.nixlore.dev>
In-Reply-To: <382579@nixpkgs.nixlore.dev>
References: <382579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382579#issuecomment-2661506142
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What removes the state directory in the first place? The user homedir should be persistent.

Me, when I want to reset the service state. I like the property of StateDirectory that it gets created when the service starts.
