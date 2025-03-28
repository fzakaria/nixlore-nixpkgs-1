From: "mertalev" <mertalev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-machine-learning: disable test test_sets_default_sess_options
Date: Fri, 28 Mar 2025 22:04:59 +0000
Message-ID: <382896.c2762679409@nixpkgs.nixlore.dev>
In-Reply-To: <382896@nixpkgs.nixlore.dev>
References: <382896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382896#issuecomment-2762679409
X-GitHub-Login: mertalev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test doesn't set the `providers` kwarg and implicitly assumes that only the `CPUExecutionProvider` is available. The test should set it explicitly for consistent behavior.
