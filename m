From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk: 2.4.3 -> 3.1.0
Date: Mon, 10 Feb 2025 14:14:07 +0000
Message-ID: <357991.c2648116921@nixpkgs.nixlore.dev>
In-Reply-To: <357991@nixpkgs.nixlore.dev>
References: <357991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357991#issuecomment-2648116921
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When removing packages (here `binwalk-full`), please add an entry in aliases.nix with a throw message to guide users. (I had to dig into git history to find this.)
