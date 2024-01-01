From: "birkb" <birkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: drbd-utils
Date: Mon, 01 Jan 2024 23:38:41 +0000
Message-ID: <277921.c1873526180@nixpkgs.nixlore.dev>
In-Reply-To: <277921@nixpkgs.nixlore.dev>
References: <277921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277921#issuecomment-1873526180
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had `/tmp` mounted with the `noexec` option. After disabling it the build works as expected.
