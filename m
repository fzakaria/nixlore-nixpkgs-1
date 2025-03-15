From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildNpmPackage: support finalAttrs through lib.extendMkDerivation
Date: Sat, 15 Mar 2025 17:05:24 +0000
Message-ID: <390099.c2726787453@nixpkgs.nixlore.dev>
In-Reply-To: <390099@nixpkgs.nixlore.dev>
References: <390099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390099#issuecomment-2726787453
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You might be interested in this pattern: [#386757 (comment)](https://github.com/NixOS/nixpkgs/pull/386757#discussion_r1980132225)

I prefer doing one thing at one time, unless the tasks are tightly coupled with each other. The overriding improvement using `finalAttrs` can be proceed in a subsequent PR.
