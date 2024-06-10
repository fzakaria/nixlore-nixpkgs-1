From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperwork: 2.2.2 -> 2.2.3
Date: Mon, 10 Jun 2024 00:25:13 +0000
Message-ID: <318545.c2156923734@nixpkgs.nixlore.dev>
In-Reply-To: <318545@nixpkgs.nixlore.dev>
References: <318545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318545#issuecomment-2156923734
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so this might be a concurrency bug, because I only got it on build nodes with >= 48 CPU threads (and reproducible there). @JohnRTitor: How many CPU threads did you use?

Need to head to bed, will try to continue to debug this tomorrow.
