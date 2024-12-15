From: "djds" <djds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbao: Build with native go compiler
Date: Sun, 15 Dec 2024 19:22:48 +0000
Message-ID: <365234.c2544012187@nixpkgs.nixlore.dev>
In-Reply-To: <365234@nixpkgs.nixlore.dev>
References: <365234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365234#issuecomment-2544012187
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the justification?

That's how upstream builds it and there's no need for any CGO features.
