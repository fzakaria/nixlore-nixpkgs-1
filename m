From: "tamara-schmitz" <tamara-schmitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-agent: 0.41.1 -> 0.42.0
Date: Wed, 07 Aug 2024 11:19:12 +0000
Message-ID: <331906.c2273233209@nixpkgs.nixlore.dev>
In-Reply-To: <331906@nixpkgs.nixlore.dev>
References: <331906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331906#issuecomment-2273233209
X-GitHub-Login: tamara-schmitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tamara-schmitz can you comment on why you would like to see a backport of this? Just so we are on the same page. Thanks.

I am mostly concerned about CVE-2024-24790 for network environments where IPv4 addresses are mapped to IPv6 addresses.
