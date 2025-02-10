From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldb: Fix dependency cycle between `out` and `lib` outputs
Date: Mon, 10 Feb 2025 01:33:20 +0000
Message-ID: <380775.r2604542112@nixpkgs.nixlore.dev>
In-Reply-To: <380775@nixpkgs.nixlore.dev>
References: <380775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380775#pullrequestreview-2604542112
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM and fixes a darwin bug too where `$lib` was used.

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
