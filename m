From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm-sequoia: fixup darwin build
Date: Tue, 12 Nov 2024 22:40:06 +0000
Message-ID: <355540.c2471738610@nixpkgs.nixlore.dev>
In-Reply-To: <355540@nixpkgs.nixlore.dev>
References: <355540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355540#issuecomment-2471738610
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when using rpm 4.20 on darwin it will try to load the rpm-sequoia lib as a dependency, but it looks like it tries to load `lib/librpm_sequoia.1.7.0.dylib` and not `lib/librpm_sequoia.dylib`
