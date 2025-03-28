From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: containerd crashes "failed to recover state: failed to get metadata for stored sandbox"
Date: Fri, 28 Mar 2025 09:21:43 +0000
Message-ID: <391969.c2760665063@nixpkgs.nixlore.dev>
In-Reply-To: <391969@nixpkgs.nixlore.dev>
References: <391969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391969#issuecomment-2760665063
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/393941 updates k3s to the latest releases. This will also bump containerd to 2.0.4 for `k3s_1_31` & `k3s_1_32` and resolve this issue.
