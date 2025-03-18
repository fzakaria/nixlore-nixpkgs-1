From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: package failing with GCC 14
Date: Tue, 18 Mar 2025 20:28:51 +0000
Message-ID: <388196.c2734639787@nixpkgs.nixlore.dev>
In-Reply-To: <388196@nixpkgs.nixlore.dev>
References: <388196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388196#issuecomment-2734639787
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by the looks of it, ecryptfs is failing on staging-next and also caused by gcc 14? it is complaining about "implicit declaration", see log: https://hydra.nixos.org/build/292468814/log
