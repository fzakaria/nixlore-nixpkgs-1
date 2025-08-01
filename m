From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanche-cli: init at 1.9.2
Date: Fri, 01 Aug 2025 01:03:29 +0000
Message-ID: <420680.c3141797019@nixpkgs.nixlore.dev>
In-Reply-To: <420680@nixpkgs.nixlore.dev>
References: <420680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420680#issuecomment-3141797019
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you can add `meta.badPlatforms = [ "x86_64-darwin" ];` if it is known that it is not supported at all. or if it is a supported platform and the failure can be fixed upstream then `meta.broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;`

fixed, I was missing a CGO_CFLAG
