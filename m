From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant extraComponents "discord" fails at runtime because of missing "pkg_resources" dependency
Date: Sat, 09 Nov 2024 19:14:18 +0000
Message-ID: <354790.c2466416000@nixpkgs.nixlore.dev>
In-Reply-To: <354790@nixpkgs.nixlore.dev>
References: <354790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354790#issuecomment-2466416000
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The use of `pkg_resources` in nextcord was removed in https://github.com/nextcord/nextcord/commit/5d2eff1810edd76359b66f37f731537a520c3d2c#diff-f5864302ac363947ef8ca95ee6a8e2735184345661739d1573a5e60b0396e0d5L5 but that hasn't made it to a release yet.
