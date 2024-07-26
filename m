From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libical: fix strict deps
Date: Fri, 26 Jul 2024 11:22:02 +0000
Message-ID: <324951.r2201597392@nixpkgs.nixlore.dev>
In-Reply-To: <324951@nixpkgs.nixlore.dev>
References: <324951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324951#pullrequestreview-2201597392
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Shall we delay the merge until https://github.com/NixOS/nixpkgs/pull/318226 is ready, to reduce # of rebuilds? Alternatively, if we start rebuilding with this and https://github.com/NixOS/nixpkgs/pull/329822 now we might get better reports for #318226

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
