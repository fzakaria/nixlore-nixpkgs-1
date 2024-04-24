From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: backport unreleased curl 8.7 compression bugfix
Date: Wed, 24 Apr 2024 20:40:42 +0000
Message-ID: <306633.c2075803889@nixpkgs.nixlore.dev>
In-Reply-To: <306633@nixpkgs.nixlore.dev>
References: <306633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306633#issuecomment-2075803889
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Such changes will surely need to target the `staging` branch due to causing way too much rebuilds.  (darwin stdenvs IIRC)
