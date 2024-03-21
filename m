From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.mkKdeDerivation: fix meta.pos
Date: Thu, 21 Mar 2024 17:49:08 +0000
Message-ID: <297780.c2013167535@nixpkgs.nixlore.dev>
In-Reply-To: <297780@nixpkgs.nixlore.dev>
References: <297780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297780#issuecomment-2013167535
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something is wrong here, because if we do it this way, `meta.broken` gets ignored instead.
