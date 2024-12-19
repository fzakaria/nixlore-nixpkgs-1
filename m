From: "pizzapim" <pizzapim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jellyseerr: 1.9.2 -> 2.1.0
Date: Thu, 19 Dec 2024 20:31:08 +0000
Message-ID: <360844.c2555720402@nixpkgs.nixlore.dev>
In-Reply-To: <360844@nixpkgs.nixlore.dev>
References: <360844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360844#issuecomment-2555720402
X-GitHub-Login: pizzapim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say adding `dataDir` does not make much sense because in the case of Jellyseerr, the config is equal to the data. I can confirm the package is working well, also with the `--chdir`!
