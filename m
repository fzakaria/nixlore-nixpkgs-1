From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 2024.04.1+748 -> 2024.04.2.764
Date: Wed, 03 Jul 2024 06:33:59 +0000
Message-ID: <324153.c2205199020@nixpkgs.nixlore.dev>
In-Reply-To: <324153@nixpkgs.nixlore.dev>
References: <324153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324153#issuecomment-2205199020
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on linux and working for me.
One thing though, I always have to set

```
export QT_XCB_GL_INTEGRATION=none
```

before running rstudio to make it work. Is that only me or is that something that we should put in the expression so it's always called?
