From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wowup-cf: init at 2.12.0
Date: Thu, 09 May 2024 18:11:58 +0000
Message-ID: <310189.c2103176867@nixpkgs.nixlore.dev>
In-Reply-To: <310189@nixpkgs.nixlore.dev>
References: <310189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310189#issuecomment-2103176867
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Splendid! 😊
When you are in the cloned nixpkgs folder with my branch, this should do it:

```bash
nix-build -A wowup-cf
./result/bin/wowup-cf
```
