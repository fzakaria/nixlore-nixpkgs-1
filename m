From: "bitest" <bitest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aria2: fix aria2 module listen-port and firewall settings
Date: Fri, 11 Dec 2026 02:28:40 +0000
Message-ID: <600585.c7607662081@nixpkgs.nixlore.dev>
In-Reply-To: <600585@nixpkgs.nixlore.dev>
References: <600585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600585#issuecomment-7607662081
X-GitHub-Login: bitest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211022840.2BG2hRbdnwM1HdAM4XsVV4S3Jgbd-aCnt_TzPo-ysTs@z>

This change will break your rebuild if you have already set something like `dht-listen-port = 6881` or `dht-listen-port = 6881-6999` in `services.aria2.settings` section mannually because of the option type added. But I guess there's no better way to fix this, and I don't know if I should check the "Module update" checkbox.
