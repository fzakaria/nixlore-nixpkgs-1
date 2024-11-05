From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.libpcap: disable condition on PRIVATE to expose symbol; mullvad: fix darwin build
Date: Tue, 05 Nov 2024 00:38:49 +0000
Message-ID: <352747.r2414411355@nixpkgs.nixlore.dev>
In-Reply-To: <352747@nixpkgs.nixlore.dev>
References: <352747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352747#pullrequestreview-2414411355
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

While I would prefer to use `unifdef` (especially since it’s already required) over `substituteInPlace`, I’m not going to quibble over it. I’m pretty sure the latter is more idiomatic in nixpkgs anyway.

Reviewed-by: reckenrode <reckenrode@users.noreply.github.com>
