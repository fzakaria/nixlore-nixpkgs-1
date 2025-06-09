From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] jq: disable failing time conversion test on 32 bit
Date: Mon, 09 Jun 2025 13:50:53 +0000
Message-ID: <415317.c2955858609@nixpkgs.nixlore.dev>
In-Reply-To: <415317@nixpkgs.nixlore.dev>
References: <415317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415317#issuecomment-2955858609
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, dynamic linking might be problematic according to @emilazy so skipping tests is probably the better option
