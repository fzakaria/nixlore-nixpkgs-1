From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport_17: 17.4.8 -> 17.5.0
Date: Fri, 06 Jun 2025 06:59:40 +0000
Message-ID: <414047.c2948293066@nixpkgs.nixlore.dev>
In-Reply-To: <414047@nixpkgs.nixlore.dev>
References: <414047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414047#issuecomment-2948293066
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will do a manual backport as I already stated, because there was a major structural change that didn't get backported. 
It has to target staging though, as a newer Go version is needed, that did not go through a staging cycle yet.
