From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.himalaya-vim: fix url
Date: Thu, 12 Sep 2024 12:52:53 +0000
Message-ID: <341374.c2346205137@nixpkgs.nixlore.dev>
In-Reply-To: <341374@nixpkgs.nixlore.dev>
References: <341374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341374#issuecomment-2346205137
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good thing, there is no difference between the previous (cached) derivation and the new one:

```
diff -r $(nix build nixpkgs#vimPlugins.himalaya-vim --print-out-paths) $(nix build github:GaetanLepage/nixpkgs/himalaya#vimPlugins.himalaya-vim --print-out-paths)

```
