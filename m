From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: allow setting security.acme.defaults.server = null to keep old accounts directory
Date: Tue, 04 Jun 2024 20:12:44 +0000
Message-ID: <317257.c2148339873@nixpkgs.nixlore.dev>
In-Reply-To: <317257@nixpkgs.nixlore.dev>
References: <317257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317257#issuecomment-2148339873
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The backport failed due to a conflict due to https://github.com/NixOS/nixpkgs/pull/316884 which seems to not have been backported. (IDK what the normal etiquette is with backporting typos in release notes)

My git foo is not good enough to fix this. Help would be appreciated.
