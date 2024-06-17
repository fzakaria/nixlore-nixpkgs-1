From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [Backport release-24.05] hyprland: 0.40.0-unstable-2024-05-05 -> 0.41.1; hyprwayland-scanner: 0.3.4 -> 0.3.10; hyprlandPlugins.hy3: 0.40.0 -> 0.41.0; hyprutils: init at 0.1.2; hyprlandPlugins: init upstream hyprland-plugins at 0.41.1, hy3: 0.41.0 -> 0.41.1
Date: Mon, 17 Jun 2024 14:41:25 +0000
Message-ID: <320347.c2173605507@nixpkgs.nixlore.dev>
In-Reply-To: <320347@nixpkgs.nixlore.dev>
References: <320347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320347#issuecomment-2173605507
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be able to fix by removing the meta.description change in https://github.com/NixOS/nixpkgs/pull/320347/commits/8e4fa0d94326041d46a9f39cb9faea2023f268f0#diff-be17458e33be77de31b34f9517f70d41b45b6675673dd0174607d8aacc424c48L167
