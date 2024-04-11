From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Thu, 11 Apr 2024 18:11:22 +0000
Message-ID: <288644.c2050244130@nixpkgs.nixlore.dev>
In-Reply-To: <288644@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#issuecomment-2050244130
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that's likely just some transitive dep which hydra simply hasn't built yet

I linked https://github.com/NixOS/nixpkgs/issues/301937 but actually it's a separate issue: Hydra discards `composable_kernel`'s outputs because of the size limit
