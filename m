From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: avoid pulling in fcitx5
Date: Fri, 25 Apr 2025 07:15:56 +0000
Message-ID: <401534.c2829570106@nixpkgs.nixlore.dev>
In-Reply-To: <401534@nixpkgs.nixlore.dev>
References: <401534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401534#issuecomment-2829570106
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough - but it does still pull qt dependencies unnecessarily, even if just at build time and cross is fixable
