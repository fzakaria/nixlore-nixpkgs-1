From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencommit: 3.2.7 -> 3.2.9
Date: Mon, 07 Jul 2025 12:25:18 +0000
Message-ID: <423185.c3044833076@nixpkgs.nixlore.dev>
In-Reply-To: <423185@nixpkgs.nixlore.dev>
References: <423185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423185#issuecomment-3044833076
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Nickolaus, could you please update the commit message to follow nixpkgs conventions?

Current: `chore(opencommit): update to 3.2.9`
Should be: `opencommit: 3.2.7 -> 3.2.9`

You can fix this with:
```bash
git commit --amend -m "opencommit: 3.2.7 -> 3.2.9"
git push --force
```

Thank you\!
