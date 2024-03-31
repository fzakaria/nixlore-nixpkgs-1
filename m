From: "hennk" <hennk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetryPlugins.poetry-plugin-poeblix: init at 0.10.0
Date: Sun, 31 Mar 2024 06:47:15 +0000
Message-ID: <295651.c2028577257@nixpkgs.nixlore.dev>
In-Reply-To: <295651@nixpkgs.nixlore.dev>
References: <295651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295651#issuecomment-2028577257
X-GitHub-Login: hennk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The poeblix tests assume that the plugin is installed in poetry, already (see https://github.com/spoorn/poeblix/blob/main/README.md#development , the `./devtool bootstrap` line installs poeblix into the currently installed poetry instance).

I don't know how to do this inside the check phase, maybe you have an idea?
