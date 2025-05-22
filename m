From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: allow nix-output-monitor to be optional
Date: Thu, 22 May 2025 14:58:20 +0000
Message-ID: <405648.c2901551648@nixpkgs.nixlore.dev>
In-Reply-To: <405648@nixpkgs.nixlore.dev>
References: <405648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405648#issuecomment-2901551648
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand you want to customize it, but in that case, wouldn't it be better to also inject nom in the parameters ? (Or any other runtime dependencies)
