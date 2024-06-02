From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad, nomad_1_7, nomad_1_8: build with buildGo122Module
Date: Sun, 02 Jun 2024 13:46:21 +0000
Message-ID: <316635.c2143860340@nixpkgs.nixlore.dev>
In-Reply-To: <316635@nixpkgs.nixlore.dev>
References: <316635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316635#issuecomment-2143860340
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider just using buildGoModule, since that defaults to 122 now - that way we won't have to bump it when we move to 123

Ignore this if nomad is super sensitive and would break with an autobump to 123
