From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: add toolchain paths to gradle.properties
Date: Mon, 31 Mar 2025 11:58:09 +0000
Message-ID: <366929.c2766006221@nixpkgs.nixlore.dev>
In-Reply-To: <366929@nixpkgs.nixlore.dev>
References: <366929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366929#issuecomment-2766006221
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging this will break the test introduced in #391822 I need to rewrite the test to now rely on the output of the `javaToolchains` task. Then it should be save to merge this change.
