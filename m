From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_22: 22.11.0 -> 22.12.0
Date: Fri, 20 Dec 2024 00:30:25 +0000
Message-ID: <361565.c2556015896@nixpkgs.nixlore.dev>
In-Reply-To: <361565@nixpkgs.nixlore.dev>
References: <361565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361565#issuecomment-2556015896
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed the shared SQLite revert and instead enabled the required sqlite features as documented in https://github.com/nodejs/node/pull/56318.
