From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Wed, 28 Feb 2024 03:28:32 +0000
Message-ID: <284551.c1968139869@nixpkgs.nixlore.dev>
In-Reply-To: <284551@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#issuecomment-1968139869
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lassulus We need both types, because both occur in the wild, in RFC 42 settings.

> Other sum type in development

Not intended to compete, but a statement of fact. In a non-RFC 42 context they are alternatives to each other, and I don't think I care which one gets chosen by module authors.
