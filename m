From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbclPackages.cl-autowrap: compile cl-autowrap/libffi
Date: Mon, 24 Jun 2024 23:03:43 +0000
Message-ID: <278663.c2187574518@nixpkgs.nixlore.dev>
In-Reply-To: <278663@nixpkgs.nixlore.dev>
References: <278663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278663#issuecomment-2187574518
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm yes, it's compiling from src instead of from pwd so that "go-to-definition" works. I didn't know how to do that differently. I saw that SBCL does have the required parameter to with-compilation-unit, but didn't dig into others. Maybe we can fix it.

For now you could use patches, postPatch to alter sources
