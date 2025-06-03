From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libplacebo: revert `mpv`-breaking change
Date: Tue, 03 Jun 2025 20:00:21 +0000
Message-ID: <412889.c2936975113@nixpkgs.nixlore.dev>
In-Reply-To: <412889@nixpkgs.nixlore.dev>
References: <412889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412889#issuecomment-2936975113
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great point! `mpv` in `staging` indeed works without the patch. I'll poke a bit around the actual change in `shaderc` and propose the revert.
