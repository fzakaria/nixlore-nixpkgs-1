From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xformers: 0.03 -> 0.0.23.post1, add cuda support
Date: Thu, 01 Feb 2024 08:08:57 +0000
Message-ID: <285495.c1920730720@nixpkgs.nixlore.dev>
In-Reply-To: <285495@nixpkgs.nixlore.dev>
References: <285495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285495#issuecomment-1920730720
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also something needs to be done with update script, as xformers was downgraded twice at this point:
![image](https://github.com/NixOS/nixpkgs/assets/6235312/1e1d1f34-a1d0-4520-9447-d8b800c8ed50)
https://github.com/NixOS/nixpkgs/pull/271586#issuecomment-1916656484
