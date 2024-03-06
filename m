From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix longstanding bug in lua envHook causing relative module imports to stop working
Date: Wed, 06 Mar 2024 18:34:05 +0000
Message-ID: <289135.c1981538794@nixpkgs.nixlore.dev>
In-Reply-To: <289135@nixpkgs.nixlore.dev>
References: <289135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289135#issuecomment-1981538794
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat these errors look related to an invalid luarocks config. I've submitted some changes in that area so I'll have a look. 

EDIT still it's weird, I usually run in my fork whatever I submitted to staging and have no issue..
