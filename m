From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Wed, 02 Jul 2025 12:43:55 +0000
Message-ID: <409797.c3027736743@nixpkgs.nixlore.dev>
In-Reply-To: <409797@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#issuecomment-3027736743
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@h0nlg Could you please provide a concrete example where a list would be necessary? As I said, for rsync and bash we only need one specific pattern that is actually used for CVEs, and all other patterns would be invalid, and there is no point in querying database with patterns that will never match anything.
