From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawterm: 0-unstable-2024-10-04 -> 0-unstable-2025-01-13
Date: Tue, 14 Jan 2025 23:48:12 +0000
Message-ID: <373371.r2551262968@nixpkgs.nixlore.dev>
In-Reply-To: <373371@nixpkgs.nixlore.dev>
References: <373371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373371#pullrequestreview-2551262968
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works just fine, the issue with the wayland test is due to cage changing their expectations a bit on the ordering of RPC calls. That can be fixed but will require changes upstream. Manually tested what's there for both x11 and wayland.

Reviewed-by: majiru <majiru@users.noreply.github.com>
