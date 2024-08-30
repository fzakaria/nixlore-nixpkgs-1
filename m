From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tinyxxd: init at 1.3.5, use as default xxd
Date: Fri, 30 Aug 2024 15:25:56 +0000
Message-ID: <335277.c2321608281@nixpkgs.nixlore.dev>
In-Reply-To: <335277@nixpkgs.nixlore.dev>
References: <335277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335277#issuecomment-2321608281
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All right, I think we're in shape for this transition.

- [x] Release note with "keep calm and carry on" added.
- [x] License details finessed
- [x] `meta.priority` vs. `vim.xxd` set

I think we're ready to replace `vim.xxd` and make `vim` updates no longer have to go through staging.
