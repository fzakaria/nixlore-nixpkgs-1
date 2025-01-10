From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php84Packages.composer: 2.8.1 -> 2.8.4
Date: Fri, 10 Jan 2025 17:35:04 +0000
Message-ID: <372696.c2583326841@nixpkgs.nixlore.dev>
In-Reply-To: <372696@nixpkgs.nixlore.dev>
References: <372696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372696#issuecomment-2583326841
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the composer load order fix affect hashes of any packages using builder2?

I just tried a few things, and nothing has changed (PHPUnit, PHPStan, PSalm).
