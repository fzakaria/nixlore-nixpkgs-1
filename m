From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_latest.nvidiaPackages.{stable,latest,beta}: fix build
Date: Sun, 26 Jan 2025 14:49:53 +0000
Message-ID: <375838.c2614455608@nixpkgs.nixlore.dev>
In-Reply-To: <375838@nixpkgs.nixlore.dev>
References: <375838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375838#issuecomment-2614455608
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @diniamo Look at that PR. It introduce the bad patch instead of me.

#376846 did not introduce `nvidia-nv-Convert-symbol-namespace-to-string-literal.patch`. This PR did.

565.77 builds cleanly for me on master, though.
