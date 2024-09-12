From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.gina-vim: rename plugin to fix alias
Date: Thu, 12 Sep 2024 12:16:28 +0000
Message-ID: <341309.c2346127574@nixpkgs.nixlore.dev>
In-Reply-To: <341309@nixpkgs.nixlore.dev>
References: <341309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341309#issuecomment-2346127574
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have simply ran the update script and propose that we merge this.

Current update script is broken and doesn't do what I described, it is fixed in https://github.com/NixOS/nixpkgs/pull/336137. Though, for some reason, it correctly renamed the plugin

Also, let's not pollute commit history and change only parts that are related to this PR. And return deprecation please, it should work now
