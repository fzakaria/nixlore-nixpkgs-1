From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.6.1 -> 0.6.2
Date: Thu, 17 Oct 2024 12:16:07 +0000
Message-ID: <349023.c2419381962@nixpkgs.nixlore.dev>
In-Reply-To: <349023@nixpkgs.nixlore.dev>
References: <349023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349023#issuecomment-2419381962
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All tests passed.  I've noticed that some of the tests print:

```
Fontconfig error: Cannot load default config file: No such file: (null)
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
```

That's not new with this commit, and doesn't seem to cause the tests to fail, but maybe it's interesting.
