From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Petsc
Date: Tue, 04 Feb 2025 12:40:45 +0000
Message-ID: <379332.c2633792697@nixpkgs.nixlore.dev>
In-Reply-To: <379332@nixpkgs.nixlore.dev>
References: <379332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379332#issuecomment-2633792697
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3.21.4->3.22.3

Unfortunately this update breaks PFLOTRAN, which I've just packaged :sweat_smile:  But anyway, that is a PFLOTRAN issue hopefully fixed in the next release. Thus, if you require this update, don't feel hold back by the PFLOTRAN breakage.
