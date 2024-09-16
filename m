From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] package overrides using a mini module system
Date: Mon, 16 Sep 2024 11:11:43 +0000
Message-ID: <312432.c2352623910@nixpkgs.nixlore.dev>
In-Reply-To: <312432@nixpkgs.nixlore.dev>
References: <312432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312432#issuecomment-2352623910
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

multiple overrides are definitely a thing in nixos

consider a module which provides a `package` option watch requires a specific option - and allows the user to further customize options

i don't recall the concrete example to link at the moment but i if you look you will find it
