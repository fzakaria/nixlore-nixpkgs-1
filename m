From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomplate: 3.11.8 -> 4.1.0
Date: Sat, 06 Jul 2024 20:08:28 +0000
Message-ID: <325009.c2211945328@nixpkgs.nixlore.dev>
In-Reply-To: <325009@nixpkgs.nixlore.dev>
References: <325009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325009#issuecomment-2211945328
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You were probably able to remove the patching because the builder is now not able to find any tests, which is not an _entirely_ great situation.
