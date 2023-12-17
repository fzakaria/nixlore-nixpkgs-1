From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] angie: init at 1.4.0
Date: Sun, 17 Dec 2023 13:11:39 +0000
Message-ID: <268806.r1785436828@nixpkgs.nixlore.dev>
In-Reply-To: <268806@nixpkgs.nixlore.dev>
References: <268806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268806#pullrequestreview-1785436828
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 268806` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  20 packages built:

- angie
- angie-console-light
- angie-console-light.doc
- angie.doc
- angieQuic
- angieQuic.doc
- devpi-client
- devpi-client.dist
- devpi-server
- devpi-server.dist
- nginx (nginxStable)
- nginx.doc (nginxStable.doc)
- nginxMainline
- nginxMainline.doc
- nginxQuic
- nginxQuic.doc
- nginxShibboleth
- nginxShibboleth.doc
- openresty
- openresty.doc

All tests pass and diff LGTM.

Would it make sense to advertise `angie` and the Quic variants in the description of `services.nginx.package`?

The proposed changes where i change the test parametrization from strings to derivations are not _required_, just a suggestion. If you do chose to adopt them, please also do so in `nixos/tests/nginx-variants.nix`.
