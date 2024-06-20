From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xsimd: fix cross compilation
Date: Thu, 20 Jun 2024 16:37:29 +0000
Message-ID: <321288.c2181111955@nixpkgs.nixlore.dev>
In-Reply-To: <321288@nixpkgs.nixlore.dev>
References: <321288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321288#issuecomment-2181111955
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe a comment such as:

```
# Setting strictDeps helps raise the chance that xsimd will be able to be cross compiled as well
```

But format it to 80 characters please :)
