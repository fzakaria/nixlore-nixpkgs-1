From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: `allowUnreproducibleOptimizations` nixpkgs config option
Date: Tue, 03 Sep 2024 20:11:23 +0000
Message-ID: <330124.c2327351569@nixpkgs.nixlore.dev>
In-Reply-To: <330124@nixpkgs.nixlore.dev>
References: <330124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330124#issuecomment-2327351569
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MrQubo that seems like a flaw with `impureUseNativeOptimizations` then, as it really should enable PGO by default. I'm not experienced enough with PGO to know where to start modifying that though.
