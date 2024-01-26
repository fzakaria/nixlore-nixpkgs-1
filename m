From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp_202401: init at 20240116.0
Date: Fri, 26 Jan 2024 15:54:41 +0000
Message-ID: <283956.c1912290350@nixpkgs.nixlore.dev>
In-Reply-To: <283956@nixpkgs.nixlore.dev>
References: <283956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283956#issuecomment-1912290350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, if you can't test this locally because of the low cache hits on staging, you could do a rebase to the merge base of master and staging, which could be cached a lot better.
