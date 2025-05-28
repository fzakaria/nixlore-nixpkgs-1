From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.AlienLibGumbo: fix build
Date: Wed, 28 May 2025 20:44:43 +0000
Message-ID: <411028.c2917567259@nixpkgs.nixlore.dev>
In-Reply-To: <411028@nixpkgs.nixlore.dev>
References: <411028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411028#issuecomment-2917567259
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > ld: unknown option: -mmacosx-version-min=11.3
```

maybe mark as broken on darwin
