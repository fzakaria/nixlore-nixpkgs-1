From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Tue, 14 May 2024 10:56:15 +0000
Message-ID: <290715.c2109898724@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2109898724
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks promising so far, I'm currently trying to repackage #290867 with fetchPnpmDeps, but it requires nodejs 18.
buildNpmPackage had an easy way to override the nodejs package, I don't think there is an easy way to do that without overriding nodePackages here, right?
Would be nice to have a similar option here as well.
