From: "glaeqen" <glaeqen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspell: fix wrap aspell with data-dirs
Date: Mon, 26 Jan 2026 22:00:20 +0000
Message-ID: <411500.c3801959732@nixpkgs.nixlore.dev>
In-Reply-To: <411500@nixpkgs.nixlore.dev>
References: <411500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411500#issuecomment-3801959732
X-GitHub-Login: glaeqen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zenMaya  This broke `aspellWithDicts` for me, now aspell does not see any filters. "share/aspell" directory does not exist. Do I do something wrong?
