From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk: pyopenssl >= 24.3.0 not supported
Date: Thu, 29 May 2025 15:03:30 +0000
Message-ID: <379291.c2919684919@nixpkgs.nixlore.dev>
In-Reply-To: <379291@nixpkgs.nixlore.dev>
References: <379291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379291#issuecomment-2919684919
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Overriding pyopenssl is unacceptable because that requires rebuilding too many packages just for google-cloud-sdk.~
Instead, someone should make a PR that unvendors the latter's dependencies like oauth2client.

EDIT: Actually, this doesn't cause very many rebuilds. But I still think everything should be unvendored, especially because an old pyopenssl can have vulnerabilities.
