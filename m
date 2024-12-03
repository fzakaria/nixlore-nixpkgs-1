From: "KaylorBen" <KaylorBen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] razer-cli: init at 2.2.1
Date: Tue, 03 Dec 2024 03:54:19 +0000
Message-ID: <348822.c2513492547@nixpkgs.nixlore.dev>
In-Reply-To: <348822@nixpkgs.nixlore.dev>
References: <348822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348822#issuecomment-2513492547
X-GitHub-Login: KaylorBen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM except I still don't really understand we can't just package the stable version

I don't have a strong reason, but the last git commit is many months old, so I would rather have those small fixes in the package when it seems unlikely they'll show up in a stable numbered version any time soon if ever.
