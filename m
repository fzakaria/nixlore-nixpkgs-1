From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fcitx5: 5.1.5 -> 5.1.6
Date: Sun, 07 Jan 2024 04:56:29 +0000
Message-ID: <279288.r1807668842@nixpkgs.nixlore.dev>
In-Reply-To: <279288@nixpkgs.nixlore.dev>
References: <279288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279288#pullrequestreview-1807668842
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Reviewed upstream packaging related changes, tested basic functionality. As all fcitx5 components now supports qt6, we might want to do the migration in a followup pr. (And we should use sd-event instead of libuv for event loop)

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
