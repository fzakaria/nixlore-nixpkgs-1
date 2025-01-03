From: "pksunkara" <pksunkara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgx_ulid: init at 0.1.5
Date: Fri, 03 Jan 2025 03:02:42 +0000
Message-ID: <312398.c2568637184@nixpkgs.nixlore.dev>
In-Reply-To: <312398@nixpkgs.nixlore.dev>
References: <312398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312398#issuecomment-2568637184
X-GitHub-Login: pksunkara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> mv ${installDir}/${pname}--${version}.sql ${installDir}/ulid--${version}.sql

I think it should move all `${pname}--*.sql`. That is how postgres upgrades extensions. We currently don't have them because I have an open issue to add those. pksunkara/pgx_ulid#49
