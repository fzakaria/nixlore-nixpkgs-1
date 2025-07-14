From: "Conni2461" <Conni2461@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxysql: 2.7.1 -> 3.0.1
Date: Mon, 14 Jul 2025 06:42:23 +0000
Message-ID: <419931.c3068032447@nixpkgs.nixlore.dev>
In-Reply-To: <419931@nixpkgs.nixlore.dev>
References: <419931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419931#issuecomment-3068032447
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work, we have this fix now live in prod. And this package is currently broken and doesnt build. Also on 25.05. In order to fix the build for 25.05 we would need to pin openssl to version 3.3.1 (see https://github.com/sysown/proxysql/tree/v2.7.3/deps/libssl) which isnt ideal. The other solution is to backport this PR or figureout what patches are required to build 2.7.3 against a newer openssl so we dont have to pin that.
