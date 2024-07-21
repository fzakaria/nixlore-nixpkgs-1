From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.network: ipv6 type, mkNetworkingOption and lib documentation
Date: Sun, 21 Jul 2024 20:46:58 +0000
Message-ID: <326765.c2241769440@nixpkgs.nixlore.dev>
In-Reply-To: <326765@nixpkgs.nixlore.dev>
References: <326765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326765#issuecomment-2241769440
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the `fromString` function and left only one type. So now functions like lastAddress and others will take a raw string as input.
