From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: mark version < 30 as insecure and tell users to use emacs30
Date: Sat, 01 Mar 2025 20:03:30 +0000
Message-ID: <386174.c2692391226@nixpkgs.nixlore.dev>
In-Reply-To: <386174@nixpkgs.nixlore.dev>
References: <386174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386174#issuecomment-2692391226
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `emacs-macport` has no maintainer and probably has more CVEs since it is only `29.1` in Nixpkgs.  Hopefully, some affected users of this PR will volunteer to maintain it.
