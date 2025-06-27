From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfarranger: 1.12.0 -> 1.12.1
Date: Fri, 27 Jun 2025 11:56:58 +0000
Message-ID: <420187.c3012762154@nixpkgs.nixlore.dev>
In-Reply-To: <420187@nixpkgs.nixlore.dev>
References: <420187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420187#issuecomment-3012762154
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

25.05 is not affected by the python thing because it is still on 3.12, but we probably should be backporting this. That said, we need to backport 1.12.0 first, i'll do that manually.
