From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vigra: unstable-2022-01-11 -> 1.12.1
Date: Wed, 22 Jan 2025 12:35:12 +0000
Message-ID: <375773.c2607133867@nixpkgs.nixlore.dev>
In-Reply-To: <375773@nixpkgs.nixlore.dev>
References: <375773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375773#issuecomment-2607133867
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with this library, but I'll review the code and leave some general suggestions.

Are there some specific tests I could perform? The upstream has prepared some tests, but they don't get run as this package doesn't come with `doCheck = true`. Is there any reason blocking the tests to run for this package? It would be easier for reviewers to approve a change with the checks.
