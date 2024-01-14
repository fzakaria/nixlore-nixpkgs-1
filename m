From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/parsedmarc: Fix build and runtime
Date: Sun, 14 Jan 2024 23:30:05 +0000
Message-ID: <280940.c1891110348@nixpkgs.nixlore.dev>
In-Reply-To: <280940@nixpkgs.nixlore.dev>
References: <280940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280940#issuecomment-1891110348
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The backporting of the package fix is needed indeed :/

Parsedmarc tests on `release-23.11` do also fail with `ModuleNotFoundError: No module named 'elastic_transport'`.
