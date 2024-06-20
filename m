From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: add systemd-getty-generator
Date: Thu, 20 Jun 2024 23:25:52 +0000
Message-ID: <321358.c2181710100@nixpkgs.nixlore.dev>
In-Reply-To: <321358@nixpkgs.nixlore.dev>
References: <321358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321358#issuecomment-2181710100
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli PTAL, I feel like this generator should be automatically picked up by systemd due to it existing [here](https://github.com/systemd/systemd/blob/d42edbf1b8d218757b854ecf52678fdcbad1d256/src/basic/path-lookup.c#L829), but does not unless it's set in the NixOS config like in this PR
