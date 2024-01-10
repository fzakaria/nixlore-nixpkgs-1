From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-cli: 0.41.0 -> 2.0.6
Date: Wed, 10 Jan 2024 12:29:08 +0000
Message-ID: <279832.c1884758740@nixpkgs.nixlore.dev>
In-Reply-To: <279832@nixpkgs.nixlore.dev>
References: <279832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279832#issuecomment-1884758740
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for now, is it best to just hard code the version numbers?

Yes, but `rev`should point to the actual commit at which the version was published on NPM rather than the most recent immich version.
