From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uamqp: add patch for CVE-2024-21646
Date: Tue, 23 Jan 2024 22:15:49 +0000
Message-ID: <280757.c1907010456@nixpkgs.nixlore.dev>
In-Reply-To: <280757@nixpkgs.nixlore.dev>
References: <280757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280757#issuecomment-1907010456
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that upstream has published the version 1.6.7 with the fix (https://github.com/Azure/azure-uamqp-python/commit/c85efcd12c249999eb8a1064b7d4fd8c7715c780) thanks to your nudge. I'm guessing we should upgrade instead of applying the patch?
