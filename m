From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.cross.sanity: add pkgs.pkgsMusl.pkgsCross.gnu64.hello
Date: Thu, 26 Oct 2023 04:49:12 +0000
Message-ID: <262876.c1780409744@nixpkgs.nixlore.dev>
In-Reply-To: <262876@nixpkgs.nixlore.dev>
References: <262876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262876#issuecomment-1780409744
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is currently only expected to work on x86_64-linux — is there a way to encode that?

Good point!  See ec15933f4ccc.

Note that Hydra does not run these tests yet.
