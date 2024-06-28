From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/suricata: init module
Date: Fri, 28 Jun 2024 07:57:43 +0000
Message-ID: <313671.c2196353699@nixpkgs.nixlore.dev>
In-Reply-To: <313671@nixpkgs.nixlore.dev>
References: <313671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313671#issuecomment-2196353699
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests would be a great idea. Some example config on a host that shows hitting it with the [EICAR test string](https://en.wikipedia.org/wiki/EICAR_test_file), if there's a rule for that, would be awesome.

EDIT: if we do this, it's also a good idea to make sure the verbatim EICAR test string doesn't end up in nixpkgs, so we don't trigger false positives in virus scanners forever. Something like `$(echo ... | base64 -w0 | rev)` should be sufficient.
