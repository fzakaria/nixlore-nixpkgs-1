From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] paperless-ngx: 2.14.7 -> 2.15.1
Date: Mon, 14 Apr 2025 20:37:34 +0000
Message-ID: <397828.c2802928521@nixpkgs.nixlore.dev>
In-Reply-To: <397828@nixpkgs.nixlore.dev>
References: <397828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397828#issuecomment-2802928521
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is completely busted after the staging merge. https://github.com/NixOS/nixpkgs/pull/398537 gets things building up to paperless itself, and then it fails with a bunch of unsatisfied dependencies.
