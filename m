From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installation-device: remove warning about mdadm
Date: Mon, 11 Dec 2023 15:12:19 +0000
Message-ID: <273308.c1850276044@nixpkgs.nixlore.dev>
In-Reply-To: <273308@nixpkgs.nixlore.dev>
References: <273308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273308#issuecomment-1850276044
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling the monitor service is basically impossible due to the convoluted structure of the upstream udev rules.
