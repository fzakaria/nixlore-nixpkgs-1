From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Mon, 01 Apr 2024 15:43:02 +0000
Message-ID: <296679.c2030020963@nixpkgs.nixlore.dev>
In-Reply-To: <296679@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#issuecomment-2030020963
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I've added a commit with some of the discussed changes, please take a look.

Remaining items:

- adopt test to run `ocis init` first. Little bit of search didn't yield a result so the test is failing.
- adopt @Ramblurr 's suggested test of actually loggin into the service
- Clean up commits

I also forgot about `proxy.yaml`, but I think we can add that to `configDir` docstring. Let me know what you think.
