From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golly: fix build on darwin
Date: Wed, 21 May 2025 21:57:29 +0000
Message-ID: <409514.c2899345527@nixpkgs.nixlore.dev>
In-Reply-To: <409514@nixpkgs.nixlore.dev>
References: <409514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409514#issuecomment-2899345527
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, looks like parallel building causes it to fail nondeterministically (again on the lua building phase)
