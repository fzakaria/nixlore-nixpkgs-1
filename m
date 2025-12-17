From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: fix tree-sitter-{org-nvim,markdown-inline} pnames
Date: Wed, 17 Dec 2025 17:49:09 +0000
Message-ID: <324770.c3666491193@nixpkgs.nixlore.dev>
In-Reply-To: <324770@nixpkgs.nixlore.dev>
References: <324770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324770#issuecomment-3666491193
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> still valid ? linked issue is closed

Looks like #360388 resolved it by manually adjusting the offending grammar definitions. I think it's fine to close this one then since that solution seems to have worked and this approach might be too broad.
