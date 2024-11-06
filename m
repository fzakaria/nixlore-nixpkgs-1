From: "saiintbrisson" <saiintbrisson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulumi: 3.122.0 -> 3.137.0
Date: Wed, 06 Nov 2024 14:05:03 +0000
Message-ID: <352221.c2459844314@nixpkgs.nixlore.dev>
In-Reply-To: <352221@nixpkgs.nixlore.dev>
References: <352221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352221#issuecomment-2459844314
X-GitHub-Login: saiintbrisson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would setting `PULUMI_DISABLE_AUTOMATIC_PLUGIN_ACQUISITION=true` while running tests prevent the API rate limit issue? See [pulumi/pulumi#15900](https://github.com/pulumi/pulumi/issues/15900).

Oh, tysm. Seems like it does help, pushed it.
