From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk: pyopenssl >= 24.3.0 not supported
Date: Tue, 25 Mar 2025 06:59:28 +0000
Message-ID: <379291.c2750280484@nixpkgs.nixlore.dev>
In-Reply-To: <379291@nixpkgs.nixlore.dev>
References: <379291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379291#issuecomment-2750280484
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested again `google-cloud-sdk` on latest master, problem is gone, [pyopenssl patch](https://github.com/NixOS/nixpkgs/pull/384452) is not necessary anymore, most likely some recent bump resolved this issue.

@dotlambda I haven't tested `google-api-python-client` with your [PR](https://github.com/NixOS/nixpkgs/pull/392968), it looks like `google-cloud-sdk`  uses vendored google-api-python-client.
