From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bento: init at 1.4.1
Date: Wed, 29 Jan 2025 07:52:12 +0000
Message-ID: <376799.c2620919926@nixpkgs.nixlore.dev>
In-Reply-To: <376799@nixpkgs.nixlore.dev>
References: <376799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376799#issuecomment-2620919926
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails for me on `darwin`:
```
Running phase: buildPhase
Building subPackage ./cmd/bento
public/components/sql/package.go:17:2: cannot find module providing package github.com/microsoft/gocosmos: import lookup disabled by -mod=vendor
```
