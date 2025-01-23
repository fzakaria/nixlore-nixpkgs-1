From: "thomasfire" <thomasfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network: make network setup service do not depend on udev, and fix typo with greTunnels
Date: Thu, 23 Jan 2025 07:54:02 +0000
Message-ID: <373931.c2609086738@nixpkgs.nixlore.dev>
In-Reply-To: <373931@nixpkgs.nixlore.dev>
References: <373931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373931#issuecomment-2609086738
X-GitHub-Login: thomasfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is logical for `-netdev.service` to depend on udevd service, and for `network-addresses-*` to depend on `-netdev.service` , so it would be guaranteed that these services run only when udevd is present.
