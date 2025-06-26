From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-newt: rename from newt-go
Date: Thu, 26 Jun 2025 07:32:24 +0000
Message-ID: <419531.c3007486618@nixpkgs.nixlore.dev>
In-Reply-To: <419531@nixpkgs.nixlore.dev>
References: <419531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419531#issuecomment-3007486618
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The situation is unfortunate as two of the three names upstream has chosen are already used by other open source projects and are present in Nixpkgs. I guess that this lead to `fosrl-pangolin` in the first place. `newt-go` is also a result of this.

Yep, ran into this issue in the very beginning and decided on prefixing so it was clear what packages are part of the ecosystem. This way a google search will also result in the correct source being found. 

> The proper solution would be to ask upstream to rename but as this is likely not going to happen. If we agree that going the route with prefixing is an exception for convenience and not set precedence then I fine with with.

Fine by me as well :+1:
