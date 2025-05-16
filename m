From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "freerdp: drop freerdp 2.x, move to by-name"
Date: Fri, 16 May 2025 21:17:51 +0000
Message-ID: <407731.c2887693220@nixpkgs.nixlore.dev>
In-Reply-To: <407731@nixpkgs.nixlore.dev>
References: <407731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407731#issuecomment-2887693220
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to get `guacamole` working again, I need to build the development version, but there's a bug in freerdp, so I need to build the dev version too ...  but it fails... and it's too late for me to fix it now.

```
       >   --------------------------------------------
       >    You are building against a development version of FreeRDP. Non-release
       >    versions of FreeRDP may have differences in behavior that are impossible to
       >    check for at build time. This may result in memory leaks or other strange
       >    behavior.
       >
       >    *** PLEASE USE A RELEASED VERSION OF FREERDP IF POSSIBLE ***
       >
       >    If you are ABSOLUTELY CERTAIN that building against this version of FreeRDP
       >    is OK, rerun configure with the --enable-allow-freerdp-snapshots
       >   --------------------------------------------
```

Give me a bit of time, I'll look into it during the weekend, I rather not re-introduce a potential problematic dependency in the tree.

Perhaps I should just copy paste that `freerdp2` and make it available only for `guacamole-server`... well in any case there are differents solutions, I'll let you know the outcome of my investigations during the weekend.
