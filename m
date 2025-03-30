From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lp_solve: External Language Interfaces (XLI): support CPLEX, LINDO, MPS, and XPRESS input formats
Date: Sun, 30 Mar 2025 21:51:23 +0000
Message-ID: <374723.c2764761811@nixpkgs.nixlore.dev>
In-Reply-To: <374723@nixpkgs.nixlore.dev>
References: <374723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374723#issuecomment-2764761811
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without xli support, lp_solve only understands the lp format. This lp format is used only by lp_solve, and is different from the  CPLEX and Xpress LP formats.

Not surprisingly, people are filing bug reports about missing xli support: https://groups.google.com/g/lp_solve/c/pviQYhaxOYc

This pull request has been collecting dust for a few months. Can it be merged? @sergei-mironov
