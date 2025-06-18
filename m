From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fuse3: avoid infinite recursion, don't build examples
Date: Wed, 18 Jun 2025 16:04:35 +0000
Message-ID: <417899.c2984851685@nixpkgs.nixlore.dev>
In-Reply-To: <417899@nixpkgs.nixlore.dev>
References: <417899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417899#issuecomment-2984851685
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay what the hell? Fuse itself breaks on musl, even with this patch (unrelated reasons)?
