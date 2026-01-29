From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `pnpmInstallHook`?
Date: Thu, 29 Jan 2026 14:01:44 +0000
Message-ID: <317927.c3817880963@nixpkgs.nixlore.dev>
In-Reply-To: <317927@nixpkgs.nixlore.dev>
References: <317927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317927#issuecomment-3817880963
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Eveeifyeve You'll end up having completely different implementations for two builders separated by a single flag. That's a huge red flag to just make them separate.
