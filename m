From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] python3Packages.timy: init at 0.4.2
Date: Sat, 20 Jul 2024 16:47:10 +0000
Message-ID: <328110.c2241203564@nixpkgs.nixlore.dev>
In-Reply-To: <328110@nixpkgs.nixlore.dev>
References: <328110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328110#issuecomment-2241203564
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python311Packages.timy python312Packages.timy python311Packages.timy.passthru.tests python312Packages.timy.passthru.tests
