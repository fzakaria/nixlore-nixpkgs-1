From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: mark as broken on x86_64-darwin
Date: Thu, 01 Aug 2024 11:29:07 +0000
Message-ID: <331373.c2262808635@nixpkgs.nixlore.dev>
In-Reply-To: <331373@nixpkgs.nixlore.dev>
References: <331373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331373#issuecomment-2262808635
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder what's causing it. There seem to be a good deal of tests that have to be disabled on Darwin (at least at dlang-nix) but this is not a test, it's a failure of build itself :frowning_face: .
