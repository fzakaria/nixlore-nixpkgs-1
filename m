From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Wed, 24 Jul 2024 20:48:32 +0000
Message-ID: <314440.c2248872491@nixpkgs.nixlore.dev>
In-Reply-To: <314440@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#issuecomment-2248872491
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dpc, you can [`rad-system seed $rid`](https://radicle.xyz/guides/seeder#setting-a-repositorys-seeding-policy),
where `rad-system` is installed by `services.radicle` to execute `rad` inside the namespaces of `radicle-node.service`,
and `$rid` is given by `rad .` in your git repository.
