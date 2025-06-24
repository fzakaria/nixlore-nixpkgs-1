From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Tue, 24 Jun 2025 07:20:18 +0000
Message-ID: <416148.c2999125069@nixpkgs.nixlore.dev>
In-Reply-To: <416148@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#issuecomment-2999125069
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test won't actually test things other than startup and ports, and traefik will throw an error since it's trying to generate a ssl cert for `example.com`. Other than that, this look fine?
