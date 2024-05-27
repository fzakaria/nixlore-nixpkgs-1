From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: apply patches to fix libblockdev
Date: Mon, 27 May 2024 10:18:13 +0000
Message-ID: <315051.r2080584190@nixpkgs.nixlore.dev>
In-Reply-To: <315051@nixpkgs.nixlore.dev>
References: <315051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315051#pullrequestreview-2080584190
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looksed at both patches. Semantically, nop with the extras for small time_t does look correct in the context (extra seems to be for the part that does not fit into u32, after all). LGTM code-wise.

Reviewed-by: 7c6f434c <7c6f434c@users.noreply.github.com>
