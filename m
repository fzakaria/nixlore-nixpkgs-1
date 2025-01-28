From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: 0.10.7 -> 0.11.5; stalwart-mail.webadmin: 0.1.20 -> 0.1.24
Date: Tue, 28 Jan 2025 14:48:38 +0000
Message-ID: <377252.r2578499327@nixpkgs.nixlore.dev>
In-Reply-To: <377252@nixpkgs.nixlore.dev>
References: <377252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377252#pullrequestreview-2578499327
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you mind updating all the packages that set cargo hashes to set `useFetchCargoVendor = true`?  We're aiming to have that done for all packages in Nixpkgs within the next few days.
