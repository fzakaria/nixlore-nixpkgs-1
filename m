From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: don't include /var
Date: Wed, 16 Oct 2024 12:01:45 +0000
Message-ID: <348973.c2416615835@nixpkgs.nixlore.dev>
In-Reply-To: <348973@nixpkgs.nixlore.dev>
References: <348973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348973#issuecomment-2416615835
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, shouldn't it just be bind-mounted over the `/var`?

I also think that should someone really add a package that has a `var/` subdir, the expectation would be that it's in the FHS when there's no host `/var`.

If a regular old package has a `var/` subdir though, I'd consider that a bug of that package.
