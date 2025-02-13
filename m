From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] element-{web,desktop}: 1.11.91 -> 1.11.95
Date: Thu, 13 Feb 2025 11:24:51 +0000
Message-ID: <381196.c2656301319@nixpkgs.nixlore.dev>
In-Reply-To: <381196@nixpkgs.nixlore.dev>
References: <381196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381196#issuecomment-2656301319
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like element-desktop build wants to use `git` for something now:
```
yarn install v1.22.22
[1/5] Validating package.json...
[2/5] Resolving packages...
warning Resolution field "@types/node@18.19.71" is incompatible with requested version "@types/node@^17.0.36"
error Couldn't find the binary git
```

EDIT: Only found something similar in https://github.com/NixOS/nixpkgs/pull/299269
