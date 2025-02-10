From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sillytavern: init at 1.13.0
Date: Mon, 10 Feb 2025 08:52:08 +0000
Message-ID: <370468.c2647312659@nixpkgs.nixlore.dev>
In-Reply-To: <370468@nixpkgs.nixlore.dev>
References: <370468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370468#issuecomment-2647312659
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Sillytavern copies default data from `$PWD/default`, now I use `bwrap` to bind its default directory to `$PWD`.

```
1. Copy config.yaml from default/
2. Modify cookieSecret
3. Run sillytavern in the folder with the config.yaml via sillytavern --dataRoot=$PWD/data
```

@reactorhype @RedEtherbloom I was wondering if you could test the package again? Thanks for your help.
