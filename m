From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archi: build from source
Date: Wed, 14 Jan 2026 15:53:07 +0000
Message-ID: <360270.c3750231443@nixpkgs.nixlore.dev>
In-Reply-To: <360270@nixpkgs.nixlore.dev>
References: <360270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360270#issuecomment-3750231443
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this conversation today: https://github.com/archimatetool/archi/issues/1202
The maintainers seem to understand that someone will need to provide 3rd party packaging as they don't have time to support all distros. They will try to have predictable URLs. But in absence of that, building from source should work without external (apart from the source) dependencies.

I don't understand why reproducable builds would be a show-stopper. I would count those as nice to have, many packages don't have reproducable builds.
