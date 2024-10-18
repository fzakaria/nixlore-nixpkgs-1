From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] angular-language-server: init at 18.2.0
Date: Fri, 18 Oct 2024 18:40:51 +0000
Message-ID: <349521.c2423037018@nixpkgs.nixlore.dev>
In-Reply-To: <349521@nixpkgs.nixlore.dev>
References: <349521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349521#issuecomment-2423037018
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't seen be used, and I'm not sure it would be acceptable, but a cursed alternative is to do the same thing as `node2nix`/`nodePackages`: Fetch the "pre-compiled" package from `npmjs.com` or `yarnpkg.com`
