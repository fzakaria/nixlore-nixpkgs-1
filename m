From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-meta: update to 0.4.0
Date: Fri, 20 Sep 2024 08:57:56 +0000
Message-ID: <342374.c2363217693@nixpkgs.nixlore.dev>
In-Reply-To: <342374@nixpkgs.nixlore.dev>
References: <342374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342374#issuecomment-2363217693
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@presto8 `legacyPackages` `import nixpkgs` instance without permitted insecure packages. You need to make an instance yourself, and get `mautrix-meta` from that instance. You might use `config = config.nixpkgs.config` to get the config you configure with `nixpkgs.config` options. Moreover, I would suggest not using overlays for this, but instead to use `services.mautrix-meta.package` with the package
