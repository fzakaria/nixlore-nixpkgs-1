From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-wot: init at 0.11.0
Date: Fri, 24 May 2024 16:05:30 +0000
Message-ID: <313490.c2129896813@nixpkgs.nixlore.dev>
In-Reply-To: <313490@nixpkgs.nixlore.dev>
References: <313490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313490#issuecomment-2129896813
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also removed `libclang` from the `buildInputs`, because it is not really required if you also include `rustPlatform.bingenHook`.
