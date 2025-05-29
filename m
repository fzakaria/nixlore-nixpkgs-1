From: "RohanHart" <RohanHart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 2024.8.5191 -> 2025.0.5296
Date: Thu, 29 May 2025 23:01:20 +0000
Message-ID: <411943.c2920769944@nixpkgs.nixlore.dev>
In-Reply-To: <411943@nixpkgs.nixlore.dev>
References: <411943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411943#issuecomment-2920769944
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you let us know how you have been aware of that new update?

Went to install on a new machine and got a failure. Traced it back to the `deb` we were using no longer being hosted, returning a `403` instead. Guess that means this will randomly break in the future if AWS aren't going to keep old versions around in their  `apt` repository.
