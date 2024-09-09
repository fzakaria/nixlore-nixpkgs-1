From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] test-drive: 0.4.0 -> 0.5.0
Date: Mon, 09 Sep 2024 23:42:17 +0000
Message-ID: <340796.c2339338314@nixpkgs.nixlore.dev>
In-Reply-To: <340796@nixpkgs.nixlore.dev>
References: <340796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340796#issuecomment-2339338314
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this might be our problem: we are making all meson auto features enabled by default, try setting `mesonAutoFeatures = "auto";` so that auto detection actually kicks in.
