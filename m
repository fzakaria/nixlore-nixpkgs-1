From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdpls: init at unstable-2025-08-06
Date: Mon, 24 Feb 2025 18:10:30 +0000
Message-ID: <374108.c2679275824@nixpkgs.nixlore.dev>
In-Reply-To: <374108@nixpkgs.nixlore.dev>
References: <374108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374108#issuecomment-2679275824
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @sikmir! Would you like to review again?
Additional note:
Tried to use `useFetchCargoVendor` option but it gave me `KeyError: 'checksum'` error
should i just add `useFetchCargoVendor = false;`?
