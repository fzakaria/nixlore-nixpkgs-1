From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: gate `elfutils` on `lib.meta.availableOn stdenv.hostPlatform elfutils`
Date: Wed, 27 Mar 2024 14:48:03 +0000
Message-ID: <299250.r1963554702@nixpkgs.nixlore.dev>
In-Reply-To: <299250@nixpkgs.nixlore.dev>
References: <299250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299250#pullrequestreview-1963554702
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I split the commit into 7 different commits, then used `nixpkgs-review rev` on each of them to see what the rebuild counts were.
