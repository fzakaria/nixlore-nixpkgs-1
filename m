From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.73.91 -> 1.73.97
Date: Wed, 11 Dec 2024 12:18:05 +0000
Message-ID: <363052.c2535836099@nixpkgs.nixlore.dev>
In-Reply-To: <363052@nixpkgs.nixlore.dev>
References: <363052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363052#issuecomment-2535836099
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@buckley310 (you appear to be the only active maintainer), can you please look into backporting this bump to 24.05?

24.05 is not yet EOL and we need to backport security fixes in browsers to all supported channels or if that isn't possible, mark the package as insecure for that particular channel.

Note that browsers are excempt from the breaking change restrictions in stable releases/channels.

Thanks :)
