From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torch: add libnvrtc to torch's runpath
Date: Fri, 31 May 2024 18:34:34 +0000
Message-ID: <315694.c2142791633@nixpkgs.nixlore.dev>
In-Reply-To: <315694@nixpkgs.nixlore.dev>
References: <315694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315694#issuecomment-2142791633
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I ran something like `torch.randn(10, 10).to("cuda").det().item()`

Will do

> Would be nice to add something of the sort to passthru (gpu) tests

Sorry I do not quite follow. Is this a way to add tests that can be run manually but not triggered automatically?

Thanks!
