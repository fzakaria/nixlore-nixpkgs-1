From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init compressDrv and compressDrvWeb
Date: Mon, 08 Jul 2024 23:04:51 +0000
Message-ID: <292324.c2215494678@nixpkgs.nixlore.dev>
In-Reply-To: <292324@nixpkgs.nixlore.dev>
References: <292324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292324#issuecomment-2215494678
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to do `nix-build -A gitea.data-compressed` as a real-world test of this PR, and I get the following output. https://gist.github.com/philiptaron/efc3f8e17d423fe52b1b360493e4abb1

This makes me think that this PR isn't ready. Am I missing something?
