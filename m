From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonobuoy: 0.56.14 -> 0.57.1
Date: Sat, 09 Dec 2023 19:27:19 +0000
Message-ID: <272983.c1848641111@nixpkgs.nixlore.dev>
In-Reply-To: <272983@nixpkgs.nixlore.dev>
References: <272983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272983#issuecomment-1848641111
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the `rev`, is there a specific reason we need to use the actual commit? Most package will just use `${src.rev}`, `none` or `unkown`. Not sure this is worth writing a custom update script.
