From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "neomutt: 20231221 -> 20240425"
Date: Mon, 10 Jun 2024 15:18:53 +0000
Message-ID: <318819.c2158641190@nixpkgs.nixlore.dev>
In-Reply-To: <318819@nixpkgs.nixlore.dev>
References: <318819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318819#issuecomment-2158641190
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you look at the stacktrace, you can locate potential root causes for the mailbox, a non-new account with a non-zero label, the symbols are all present.
