From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.firebase-messaging: unbreak
Date: Thu, 08 May 2025 17:30:25 +0000
Message-ID: <405025.c2863780898@nixpkgs.nixlore.dev>
In-Reply-To: <405025@nixpkgs.nixlore.dev>
References: <405025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405025#issuecomment-2863780898
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then for my understanding; why is it not ideal to propagate protobuf5?

You can't have multiple versions of a Python package in a single environment.
