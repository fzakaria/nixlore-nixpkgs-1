From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rabbitmq-server: Fix building on Darwin
Date: Sun, 05 Jan 2025 09:12:18 +0000
Message-ID: <371045.c2571556456@nixpkgs.nixlore.dev>
In-Reply-To: <371045@nixpkgs.nixlore.dev>
References: <371045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371045#issuecomment-2571556456
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's still missing `__darwinAllowLocalNetworking = true;`

@DaGenix Can you add it?
