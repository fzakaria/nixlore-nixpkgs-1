From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: remove dependencies on build time only dependencies
Date: Sun, 14 Sep 2025 11:32:53 +0000
Message-ID: <423266.c3289469052@nixpkgs.nixlore.dev>
In-Reply-To: <423266@nixpkgs.nixlore.dev>
References: <423266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423266#issuecomment-3289469052
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw if somebody stumbles upon php84Extensions.gnupg failing on its tests, I can reliably reproduce this on one of my builders, but cannot on my laptop, so this looks like some timing problem in the tests and not related to this PR.
