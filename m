From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] k3s_1_30: 1.30.7+k3s1 -> 1.30.8+k3s1
Date: Tue, 24 Dec 2024 10:07:31 +0000
Message-ID: <367660.r2521774182@nixpkgs.nixlore.dev>
In-Reply-To: <367660@nixpkgs.nixlore.dev>
References: <367660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367660#pullrequestreview-2521774182
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The multi node test fails on `aarch64-linux` for ofborg because of a missing fix on 24.11, which is addressed in https://github.com/NixOS/nixpkgs/pull/367862. It's a known issue but has nothing to do with this k3s version, the other tests run fine.

LGTM

Reviewed-by: rorosen <rorosen@users.noreply.github.com>
