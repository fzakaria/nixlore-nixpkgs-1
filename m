From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailpit: 1.20.4 -> 1.21.0
Date: Mon, 28 Oct 2024 14:12:06 +0000
Message-ID: <351837.c2441706762@nixpkgs.nixlore.dev>
In-Reply-To: <351837@nixpkgs.nixlore.dev>
References: <351837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351837#issuecomment-2441706762
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossComputerGuy could we get this into 24.11?

That release adds support for socket based communication which is very useful for running multiple instances without Port conflicts required to manage multiple hostings on the same server. See https://github.com/axllent/mailpit/issues/373
