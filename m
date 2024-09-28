From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add immich version configuration option
Date: Sat, 28 Sep 2024 23:10:22 +0000
Message-ID: <345040.c2381019489@nixpkgs.nixlore.dev>
In-Reply-To: <345040@nixpkgs.nixlore.dev>
References: <345040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345040#issuecomment-2381019489
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nextcloud has a `package` option and so does immich. If there ever is a problem with upgrades we can set its default based on `system.stateVersion`.
