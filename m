From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitkraken: 11.1.0 -> 11.1.1
Date: Mon, 02 Jun 2025 10:44:18 +0000
Message-ID: <411344.c2929988644@nixpkgs.nixlore.dev>
In-Reply-To: <411344@nixpkgs.nixlore.dev>
References: <411344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411344#issuecomment-2929988644
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Malix-Labs That’s weird, it’s working fine for me on unstable. They did change where they host their artifacts, but the old location is still available.

What’s the output of this command?

```shell
curl -vvv -o https://release.axocdn.com/linux/GitKraken-v11.1.0.tar.gz
```
