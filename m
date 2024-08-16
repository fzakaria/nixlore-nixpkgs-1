From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cinny-desktop: 4.0.3 -> 4.1.0, use hashRouter
Date: Fri, 16 Aug 2024 20:44:57 +0000
Message-ID: <334805.c2294219582@nixpkgs.nixlore.dev>
In-Reply-To: <334805@nixpkgs.nixlore.dev>
References: <334805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334805#issuecomment-2294219582
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please don’t hold off on continuing to maintain and update these packages; that’s completely fine. The point of the libolm PR is just to offer users a warning about the current state of the cryptography library, and I fully expect that many will make their own threat assessment and choose to override it to continue using their preferred clients, which is totally okay. We don’t have any plans to deprecate or remove these clients given that the ecosystem is still in flux and working on migrating to other options. I’m sorry for the inconvenience to users of these packages, though; sadly `knownVulnerabilities` is the only real way we have to inform users about security risks they should be aware of.

Ah, thanks for clarifying that :)
