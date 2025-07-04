From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-web: fix build
Date: Fri, 04 Jul 2025 11:01:46 +0000
Message-ID: <414832.c3035614702@nixpkgs.nixlore.dev>
In-Reply-To: <414832@nixpkgs.nixlore.dev>
References: <414832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414832#issuecomment-3035614702
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tornado 6.5.1 has reached nixos-25.05, which makes calibre-web fail there. I believe this should be backported.
