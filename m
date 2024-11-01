From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: update provisioning patches to 1.4.0
Date: Fri, 01 Nov 2024 21:43:29 +0000
Message-ID: <352857.c2452631580@nixpkgs.nixlore.dev>
In-Reply-To: <352857@nixpkgs.nixlore.dev>
References: <352857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352857#issuecomment-2452631580
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A kanidm.tests -A kanidm.withSecretProvisioning` also passed.
