From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ldapdomaindump: 0.9.4 -> 0.10.0-unstable-2025-04-06
Date: Fri, 20 Jun 2025 20:30:11 +0000
Message-ID: <418520.c2992706832@nixpkgs.nixlore.dev>
In-Reply-To: <418520@nixpkgs.nixlore.dev>
References: <418520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418520#issuecomment-2992706832
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what I did wrong with nixpkgs review, but most of the failed packages built fine when I ran the builds manually. The only actual failures are python312Packages.patator and python313Packages.patator, which are already failing without this PR.
