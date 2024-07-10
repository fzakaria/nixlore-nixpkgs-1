From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] generateLuarocksConfig: dont generate rocks_subdir by default
Date: Wed, 10 Jul 2024 16:15:05 +0000
Message-ID: <324812.c2220944909@nixpkgs.nixlore.dev>
In-Reply-To: <324812@nixpkgs.nixlore.dev>
References: <324812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324812#issuecomment-2220944909
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it also removed the incorrect `rocksSubdir` entry from the generated luarocks config (but luarocks doesn't complain). I checked the generated configs and built some plugins they worked fine. Merging
