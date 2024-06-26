From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pebble: 2.4.0 -> 2.6.0 and fix version info
Date: Wed, 26 Jun 2024 09:29:16 +0000
Message-ID: <322331.c2191239841@nixpkgs.nixlore.dev>
In-Reply-To: <322331@nixpkgs.nixlore.dev>
References: <322331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322331#issuecomment-2191239841
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, I think this is why: https://github.com/letsencrypt/pebble/pull/420/files#diff-9033031dd64a1f3c17bc6f97c5e0c3a0375eafa6e81bbbbbaccedc6446d94c8dL299

Will need to change the test to use some other validation of the cert scope
