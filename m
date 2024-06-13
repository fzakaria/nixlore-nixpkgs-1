From: "ASHGOLDOFFICIAL" <ASHGOLDOFFICIAL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skyscraper: init at 3.14.0
Date: Thu, 13 Jun 2024 12:31:19 +0000
Message-ID: <319150.c2165523482@nixpkgs.nixlore.dev>
In-Reply-To: <319150@nixpkgs.nixlore.dev>
References: <319150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319150#issuecomment-2165523482
X-GitHub-Login: ASHGOLDOFFICIAL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This program require `7z` (found in `p7zip`) during runtime (for some operations). How can I make it available for it? If `p7zip` is installed on my system, it finds it. But I would like not to install `p7zip` system-wide. I tried different `buildInputs`, `path` (I don't know what it actually do), no success so far.
