From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix final output
Date: Fri, 14 Feb 2025 18:32:21 +0000
Message-ID: <382106.r2618544441@nixpkgs.nixlore.dev>
In-Reply-To: <382106@nixpkgs.nixlore.dev>
References: <382106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382106#pullrequestreview-2618544441
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is proposital, the idea is that if you want to use the output for scripting you can without needing to do weird hacks with `sed` etc.
