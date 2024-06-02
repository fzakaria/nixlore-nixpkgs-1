From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stalwart-mail: do not use DynamicUser
Date: Sun, 02 Jun 2024 21:49:27 +0000
Message-ID: <315697.c2144032233@nixpkgs.nixlore.dev>
In-Reply-To: <315697@nixpkgs.nixlore.dev>
References: <315697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315697#issuecomment-2144032233
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the usual way to handle this kind of file ownership changes?
Should we add an `ExecStartPre` which `chown -R` only if the root of the data directory has the wrong ownership?
Or can we just mention this change in the release notes?
