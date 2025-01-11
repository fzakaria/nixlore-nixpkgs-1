From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ejabberd: unpin erlang
Date: Sat, 11 Jan 2025 11:26:48 +0000
Message-ID: <371148.c2585209441@nixpkgs.nixlore.dev>
In-Reply-To: <371148@nixpkgs.nixlore.dev>
References: <371148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371148#issuecomment-2585209441
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chuangzhu I had wrongfully said everything was working fine. `mod_matrix_gw` is however not working with this exact error https://github.com/processone/ejabberd/issues/4244. Apparently the fixed commit has existed for quite a while, but do you have any idea what the mismatch on versions could be for why Nixpkgs is still failing despite the fix?
