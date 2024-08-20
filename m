From: "samos667" <samos667@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thorium-browser: init at 120.0.6099.235
Date: Tue, 20 Aug 2024 18:25:59 +0000
Message-ID: <284085.c2299479269@nixpkgs.nixlore.dev>
In-Reply-To: <284085@nixpkgs.nixlore.dev>
References: <284085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284085#issuecomment-2299479269
X-GitHub-Login: samos667
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi what's blocking the init of this package ? I have tested the same implementation as this PR with the most recent version of thorium and that seems really fine. (with thorium-shell working) https://github.com/samos667/nixpkgs/commit/a6a59e6eac2882dd0311be031ba8789ae23f606f

Using hyprland and nvidia 550 (hardware accel is announced to be supported in chrome://gpu but is not, like others chrom* I have tested for the moment. And normal because vaapi-nvidia only support firefox for now).

People who suffer from the lack of hardware accel supportwith thorium, is not the fact of using an Nvidia GPU ? Or AMD/Intel users do not have hardware acceleration too ? (So unlike others chrom*, and meaning that's a regression of thorium).

(Sadly, I can't respond to myself as I'm a Nvidia user...)
