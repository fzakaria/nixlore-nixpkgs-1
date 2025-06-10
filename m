From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readeck: 0.18.2 -> 0.19.2
Date: Tue, 10 Jun 2025 21:35:39 +0000
Message-ID: <411362.c2960639420@nixpkgs.nixlore.dev>
In-Reply-To: <411362@nixpkgs.nixlore.dev>
References: <411362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411362#issuecomment-2960639420
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This *should* be backported to 25.05 IMHO, as readeck does not release bugfixes for older versions. This minor release bump introduces 1 breaking change though:
[Application passwords are deprecated](https://readeck.org/en/blog/202505-readeck-19/) and need to be manually replaced with an API token by the respective end user after the upgrade.
This is not optimal, but given that this service was just freshly introduced in this NixOS release a few weeks back, this is a change we might be able to do.
