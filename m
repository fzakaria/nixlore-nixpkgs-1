From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] omnom: 0.3.0 -> 0.4.0; nixos/omnom: fix module
Date: Wed, 21 May 2025 15:11:33 +0000
Message-ID: <409314.c2898322356@nixpkgs.nixlore.dev>
In-Reply-To: <409314@nixpkgs.nixlore.dev>
References: <409314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409314#issuecomment-2898322356
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>It seems to work, it's not obvious how to actually use it though. Here’s what is required to create a user and log in without setting up SMTP:

This information is already available in the [upstream docs](https://github.com/asciimoo/omnom?tab=readme-ov-file#user-handling), though.

**PS:** The workflow of creating a token and using it will be included when we test taking a snapshot.

> Would be great to have this in the `meta.doc`

Interesting. I'm curious, what are module documentations supposed to contain in general? and what would you consider as a line to draw for users to figure out how to use the application, themselves?
