From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: finish moving to `by-name`; refactor
Date: Tue, 13 May 2025 10:09:56 +0000
Message-ID: <406638.r2836096022@nixpkgs.nixlore.dev>
In-Reply-To: <406638@nixpkgs.nixlore.dev>
References: <406638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406638#pullrequestreview-2836096022
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a minor opinonated feedback to switch from `optional` to the more explicit `optionals` (singular to plural form) to reduce the cognitive load for newcomers.

IMO, it also makes sense to me to use it when dealing with lists (plural form), like `buildInputs` or `knownVulnerabilities`.
