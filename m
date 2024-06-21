From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Clean up cross bootstrapping
Date: Fri, 21 Jun 2024 05:46:09 +0000
Message-ID: <320852.c2182043344@nixpkgs.nixlore.dev>
In-Reply-To: <320852@nixpkgs.nixlore.dev>
References: <320852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320852#issuecomment-2182043344
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
51f1ecaa59a3 Clean up cross bootstrapping
```
This one rebuilds both *-darwin stdenvs.  Let me revert the PR; you can redo it later.
