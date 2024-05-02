From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update tmuxPlugins, en masse.
Date: Thu, 02 May 2024 18:35:18 +0000
Message-ID: <272954.c2091242549@nixpkgs.nixlore.dev>
In-Reply-To: <272954@nixpkgs.nixlore.dev>
References: <272954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272954#issuecomment-2091242549
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll rebase when I get a chance. Suggestions on updating the hashes to SRI en masse would be appreciated.

Not sure what editor you use, but in nvim this sorts it 

```
:%s/sha256 = "/hash = "sha256-/
```
(except for the cpu plugin which already hash sha256- prefix).
