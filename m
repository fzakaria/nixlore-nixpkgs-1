From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoman: apply upstream patch
Date: Sun, 22 Oct 2023 18:30:13 +0000
Message-ID: <262760.c1774165595@nixpkgs.nixlore.dev>
In-Reply-To: <262760@nixpkgs.nixlore.dev>
References: <262760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262760#issuecomment-1774165595
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why did you choose to fetch the upstream patch instead of disabling the test via nix? Adding `"test_ctrl_c_clears"` to `disabledTests` would have basically the same outcome, wouldn't it? That seems like a easier option.

This would also be a viable option. I guess both can work.
Using `fetchpatch` indicates upstream is aware of the issue and the test is "officially" deactivated for now by upstream.
