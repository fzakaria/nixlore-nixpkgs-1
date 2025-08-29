From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuned: init at 2.25.1
Date: Fri, 29 Aug 2025 00:41:00 +0000
Message-ID: <357480.c3235355005@nixpkgs.nixlore.dev>
In-Reply-To: <357480@nixpkgs.nixlore.dev>
References: <357480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357480#issuecomment-3235355005
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah in my case it's failing for pretty benign reasons: the `vm.swapiness` value I declared with `boot.kernel.sysctl` can't be overridden
