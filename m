From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: allow wrapping extra prefs and policies by relative paths
Date: Sun, 20 Apr 2025 12:02:32 +0000
Message-ID: <397970.c2817138234@nixpkgs.nixlore.dev>
In-Reply-To: <397970@nixpkgs.nixlore.dev>
References: <397970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397970#issuecomment-2817138234
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to use `lib.types.either`, the previous version only accepted relative paths
