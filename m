From: "Pablito2020" <Pablito2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.insightface: disable tests on aarch64
Date: Mon, 28 Oct 2024 19:32:19 +0000
Message-ID: <351917.c2442453171@nixpkgs.nixlore.dev>
In-Reply-To: <351917@nixpkgs.nixlore.dev>
References: <351917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351917#issuecomment-2442453171
X-GitHub-Login: Pablito2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see, then I'd say this looks good. Although you probably still want to refer to `stdenv.buildPlatform.system` instead of `stdenv.system`

Done, although now that I see that stdenv differentiates between buildPlatform and hostPlatform, I don't know which of these two is showing stdenv.system (I assume host?).

Thanks for the feedback.
