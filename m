From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kvmfr: backport security patch for potential buffer overflow & build fix for linux_6_10
Date: Sat, 05 Oct 2024 04:14:31 +0000
Message-ID: <331206.r2349483155@nixpkgs.nixlore.dev>
In-Reply-To: <331206@nixpkgs.nixlore.dev>
References: <331206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331206#pullrequestreview-2349483155
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Lgtm. In the future, feel free to add the `1.severity: security` label so things like this are merged faster :)

Things done:
* Confirmed that the patches are from the upstream repository
* Checked that OfBorg builds succeed

Reviewed-by: tomodachi94 <tomodachi94@users.noreply.github.com>
