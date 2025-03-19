From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _1password-gui: Allow Linux and Darwin versions to move separately
Date: Wed, 19 Mar 2025 03:03:04 +0000
Message-ID: <390872.c2735204340@nixpkgs.nixlore.dev>
In-Reply-To: <390872@nixpkgs.nixlore.dev>
References: <390872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390872#issuecomment-2735204340
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you split the version bump into a second commit

You are right. Split that out.
Also made a change to gpg & gpgv invocations to ensure they are side effect free.
