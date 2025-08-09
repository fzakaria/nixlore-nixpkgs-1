From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.posthog: 5.4.0 -> 6.0.2
Date: Sat, 09 Aug 2025 07:36:26 +0000
Message-ID: <423074.c3170458837@nixpkgs.nixlore.dev>
In-Reply-To: <423074@nixpkgs.nixlore.dev>
References: <423074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423074#issuecomment-3170458837
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada Hi, I noticed that my one of my package broken silently due to this bump. The 6.0.0 update of posthog mention a lot of breaking change, i think it would have be better to split the package for a bit, in order to avoid such issues (the main problem is that is does not cause any build error, only a runtime crash due to missing api_key). Moreover this should have definitively been noted as a breaking change in the release notes
