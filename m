From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] feishin: 0.11.1 -> 0.12.1
Date: Thu, 30 Jan 2025 10:46:48 +0000
Message-ID: <377946.c2624139034@nixpkgs.nixlore.dev>
In-Reply-To: <377946@nixpkgs.nixlore.dev>
References: <377946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377946#issuecomment-2624139034
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed to backport #377468, which in turn is needed to depend on a newer not-yet-EOL version of electron on stable (#376166).

The bump itself does not appear to be breaking.
