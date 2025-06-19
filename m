From: "siddharth-narayan" <siddharth-narayan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl_quantum: init at 3.3.2
Date: Thu, 19 Jun 2025 19:45:01 +0000
Message-ID: <364167.c2989011280@nixpkgs.nixlore.dev>
In-Reply-To: <364167@nixpkgs.nixlore.dev>
References: <364167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364167#issuecomment-2989011280
X-GitHub-Login: siddharth-narayan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it not just an INI with a global section?

It is, so I guess you could say it's standard (even though the  INI format doesn't have a formal specification), but it doesn't seem like there's a way to convert to INI in Nix. It seems like there's only support for TOML.
