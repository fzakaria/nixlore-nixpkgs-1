From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/h2o: add simple listen.host setting, add example
Date: Sun, 02 Mar 2025 08:58:32 +0000
Message-ID: <386318.c2692630353@nixpkgs.nixlore.dev>
In-Reply-To: <386318@nixpkgs.nixlore.dev>
References: <386318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386318#issuecomment-2692630353
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wrong here. By default H2O is binding to the loopback for IPv4 & 6. Leaving the host override … & example.
