From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: don't install loadables dir for static build
Date: Sun, 03 Dec 2023 22:44:51 +0000
Message-ID: <270975.r1761386444@nixpkgs.nixlore.dev>
In-Reply-To: <270975@nixpkgs.nixlore.dev>
References: <270975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270975#pullrequestreview-1761386444
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks good to me. I can reproduce the reported non-reproducibility. It disappears with this change applied. All made changes make sense to me. The comments are clear.

Reviewed-by: wentasah <wentasah@users.noreply.github.com>
