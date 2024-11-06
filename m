From: "folliehiyuki" <folliehiyuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulumi: 3.122.0 -> 3.137.0
Date: Wed, 06 Nov 2024 03:33:28 +0000
Message-ID: <352221.c2458660454@nixpkgs.nixlore.dev>
In-Reply-To: <352221@nixpkgs.nixlore.dev>
References: <352221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352221#issuecomment-2458660454
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would setting `PULUMI_DISABLE_AUTOMATIC_PLUGIN_ACQUISITION=true` while running tests prevent the API rate limit issue? See https://github.com/pulumi/pulumi/issues/15900.
