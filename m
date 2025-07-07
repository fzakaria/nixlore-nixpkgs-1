From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/chrony: incorrect incompatibility assertion
Date: Mon, 07 Jul 2025 23:46:39 +0000
Message-ID: <423330.c3046850292@nixpkgs.nixlore.dev>
In-Reply-To: <423330@nixpkgs.nixlore.dev>
References: <423330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423330#issuecomment-3046850292
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, adding the assertion was an error. I incorrectly assumed mlock was needed for graphene-hardened to work since it was explicitly enabled in the test. This worked before somehow since the test was in fact passing previously on Hydra and only the version bump seems to have broken it? Not sure what went wrong there.
