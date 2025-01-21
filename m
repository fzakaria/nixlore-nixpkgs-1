From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geteduroam-cli: init at 0.4
Date: Tue, 21 Jan 2025 11:05:37 +0000
Message-ID: <374524.c2604414304@nixpkgs.nixlore.dev>
In-Reply-To: <374524@nixpkgs.nixlore.dev>
References: <374524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374524#issuecomment-2604414304
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we can add the runtime deps to `buildInputs` and then simply do `wrapProgram --prefix PKG_CONFIG_PATH : "$PKG_CONFIG_PATH"`
