From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AusweisApp2: 1.26.7 -> 2.0.1
Date: Wed, 08 Nov 2023 11:54:14 +0000
Message-ID: <266228.c1801738133@nixpkgs.nixlore.dev>
In-Reply-To: <266228@nixpkgs.nixlore.dev>
References: <266228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266228#issuecomment-1801738133
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the pull request already introduces a substantial number of changes to the package, this presents a great opportunity to align with best practices. Consider replacing `rec` with the `finalAttrs` pattern and eliminating the need for `with lib;` by utilizing `lib.*` directly.
