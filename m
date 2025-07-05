From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: @r-ryantm can't update oh-my-posh
Date: Sat, 05 Jul 2025 08:05:10 +0000
Message-ID: <370088.c3038426229@nixpkgs.nixlore.dev>
In-Reply-To: <370088@nixpkgs.nixlore.dev>
References: <370088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370088#issuecomment-3038426229
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this. It seems `oh-my-phosh` was updated past the version with test fails by disabling that particular test. While test fails in updates are relatively common, they don't typically repeat across version updates, especially if the bad test was disabled entirely.
