From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qownnotes: 25.1.5 -> 25.1.6
Date: Wed, 29 Jan 2025 18:35:31 +0000
Message-ID: <377623.c2622529179@nixpkgs.nixlore.dev>
In-Reply-To: <377623@nixpkgs.nixlore.dev>
References: <377623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377623#issuecomment-2622529179
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the test! I don't think the end2end tests are working on darwin, they depend on X11.
The Linux tests ran through. So we can merge in my opinion.
