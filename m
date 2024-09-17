From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-generate-config: observe device label if present
Date: Tue, 17 Sep 2024 03:05:04 +0000
Message-ID: <339995.r2308165696@nixpkgs.nixlore.dev>
In-Reply-To: <339995@nixpkgs.nixlore.dev>
References: <339995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339995#pullrequestreview-2308165696
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yes this should be preferred. Further change would be also using `by-partuuid` in favor of `by-uuid`, but that's not tested

Reviewed-by: Aleksanaa <Aleksanaa@users.noreply.github.com>
