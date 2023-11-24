From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 1.2.2 -> 1.3.0
Date: Fri, 24 Nov 2023 11:25:45 +0000
Message-ID: <269392.c1825534201@nixpkgs.nixlore.dev>
In-Reply-To: <269392@nixpkgs.nixlore.dev>
References: <269392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269392#issuecomment-1825534201
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's the issues with CI for PRs targeting `staging`.  IIRC they try to merge the PR with the target branch, and consequently the rebuild is typically way too expensive.
