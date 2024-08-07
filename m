From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openmpi: fix build on darwin
Date: Wed, 07 Aug 2024 14:17:27 +0000
Message-ID: <332983.c2273589183@nixpkgs.nixlore.dev>
In-Reply-To: <332983@nixpkgs.nixlore.dev>
References: <332983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332983#issuecomment-2273589183
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nim65s thanks for checking. I fixed the pmix config parameters but the `lib.withFeature*` functions may have broken other options on darwin. Can you please check and give me feedback what else needs to be changed. I do not have access to darwin machine, which makes debugging issues with darwin nearly impossible.
