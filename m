From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove trailing space in description
Date: Fri, 26 Jul 2024 01:42:13 +0000
Message-ID: <330042.c2251796169@nixpkgs.nixlore.dev>
In-Reply-To: <330042@nixpkgs.nixlore.dev>
References: <330042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330042#issuecomment-2251796169
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would love to give same treatment with periods, but there is about 3800 of them :sweat_smile:

```
grep -rP 'description\s+=\s+"[^"]+[.]";'
```

Should I do a tracking pr and do them block by block just like https://github.com/NixOS/nixpkgs/issues/313981?
