From: "pawelchcki" <pawelchcki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpuinfo: init at 0-unstable-2024-06-02
Date: Fri, 05 Jul 2024 11:04:55 +0000
Message-ID: <323890.c2210676694@nixpkgs.nixlore.dev>
In-Reply-To: <323890@nixpkgs.nixlore.dev>
References: <323890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323890#issuecomment-2210676694
X-GitHub-Login: pawelchcki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for very indepth review @natsukium :bow:. I've disabled the benchmark builds and used `cmakeBool` for everything as you suggested.

Also I reformatted the source using nixfmt-rfc.
