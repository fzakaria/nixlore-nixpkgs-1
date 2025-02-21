From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk: pyopenssl >= 24.3.0 not supported
Date: Fri, 21 Feb 2025 09:03:43 +0000
Message-ID: <379291.c2673979067@nixpkgs.nixlore.dev>
In-Reply-To: <379291@nixpkgs.nixlore.dev>
References: <379291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379291#issuecomment-2673979067
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened https://github.com/NixOS/nixpkgs/pull/383868, which reverts the removal of methods needed for `google-cloud-sdk` to work. I'm not sure if this is acceptable, but I think it is the most elegant solution until the `oauth2client` dependency is removed from `google-api-python-client`.
