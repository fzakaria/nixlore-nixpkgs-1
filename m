From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nekoray: enable strictDeps, fix dependency location
Date: Mon, 20 May 2024 14:01:25 +0000
Message-ID: <310206.c2120525627@nixpkgs.nixlore.dev>
In-Reply-To: <310206@nixpkgs.nixlore.dev>
References: <310206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310206#issuecomment-2120525627
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either remove `strictDeps = true;` or add `libsForQt5.qtwayland` to `buildInputs` manually.
