From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dokuwiki: 2024-02-06b -> 2025-05-14
Date: Sun, 01 Jun 2025 15:57:47 +0000
Message-ID: <407037.c2927455625@nixpkgs.nixlore.dev>
In-Reply-To: <407037@nixpkgs.nixlore.dev>
References: <407037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407037#issuecomment-2927455625
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching this! It appears the bootstrap theme was not compatible with the current version of Dokuwiki.
Since, in the meantime, dokuwiki has also received a hotfix (to 2025-05-14**a**), I have bundled this with a fix for the failing tests in #412969
