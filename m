From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.moltenvk: fix the eval on `linux`
Date: Tue, 22 Apr 2025 11:32:50 +0000
Message-ID: <400739.r2783793291@nixpkgs.nixlore.dev>
In-Reply-To: <400739@nixpkgs.nixlore.dev>
References: <400739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400739#pullrequestreview-2783793291
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ah, right. MoltenVK is Darwin-only, but it still gets eval’d on other platforms. The fix LGTM.

Reviewed-by: reckenrode <reckenrode@users.noreply.github.com>
