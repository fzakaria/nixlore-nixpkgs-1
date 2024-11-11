From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: 2024.9.0 -> 2024.10.2
Date: Mon, 11 Nov 2024 14:46:57 +0000
Message-ID: <353215.r2427487268@nixpkgs.nixlore.dev>
In-Reply-To: <353215@nixpkgs.nixlore.dev>
References: <353215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353215#pullrequestreview-2427487268
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This version of bitwarden may be unfree, see https://github.com/bitwarden/clients/issues/11611. Unfortunately they also made it quite difficult to determine the provenance of an NPM release (see [issue](https://github.com/bitwarden/sdk-internal/issues/12)). The first NPM release with its bundled LICENSE file as GPL is 0.2.0-main.2 (see [src](https://www.npmjs.com/package/@bitwarden/sdk-internal/v/0.2.0-main.2?activeTab=code)), but I think that some earlier ones may also be and they were copying the wrong license file to the NPM build.

Either way, I think it’s prudent to wait till the next release which more unambiguously does not include unfree dependencies.
