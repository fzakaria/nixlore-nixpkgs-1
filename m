From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 2.4.1 -> 2.5.1
Date: Mon, 01 Jul 2024 13:58:24 +0000
Message-ID: <306692.c2200232164@nixpkgs.nixlore.dev>
In-Reply-To: <306692@nixpkgs.nixlore.dev>
References: <306692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306692#issuecomment-2200232164
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I think you can get away with setting `enableParallelBuilding = true;` to speed things up; on my system, it was about 7x faster.
