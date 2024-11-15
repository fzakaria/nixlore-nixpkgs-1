From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golem: init at 1.0.26
Date: Fri, 15 Nov 2024 16:07:51 +0000
Message-ID: <344289.c2479321184@nixpkgs.nixlore.dev>
In-Reply-To: <344289@nixpkgs.nixlore.dev>
References: <344289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344289#issuecomment-2479321184
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage @SuperSandro2000 I use the `sed` command [from their Makefile.toml here](https://github.com/golemcloud/golem/blob/b861a50c1a9bcab8a45eec4ad70acb9ac59802e1/Makefile.toml#L395-L400) in the `postPatch` phase to patch the version.
The version test is passing now. Moreover I have addressed the other comments too.
