From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bigpemu: 1.17 -> 1.18, fix metadata
Date: Mon, 10 Feb 2025 11:42:11 +0000
Message-ID: <373863.c2647742159@nixpkgs.nixlore.dev>
In-Reply-To: <373863@nixpkgs.nixlore.dev>
References: <373863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373863#issuecomment-2647742159
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally took some time to figure this out. It turned out to be https://github.com/rafaelrc7/wayland-pipewire-idle-inhibit. Stopping the service allows bigpemu to run as intended. Odd.

Thanks for assisting me!
