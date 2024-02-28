From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renode-unstable: 1.14.0+20240222git83285cc63 -> 1.14.0+20240226git732d357b4
Date: Wed, 28 Feb 2024 01:16:31 +0000
Message-ID: <291749.c1968009662@nixpkgs.nixlore.dev>
In-Reply-To: <291749@nixpkgs.nixlore.dev>
References: <291749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291749#issuecomment-1968009662
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems we have a bug in the "delayed merge" code. so even though we marked this PR as ready for merge, the code which should run after the finished ofborg check_suite never runs. We will try to fix that today
