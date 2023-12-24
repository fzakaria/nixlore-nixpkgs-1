From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mpvScripts: Add generic tests to all drvs
Date: Sun, 24 Dec 2023 14:59:29 +0000
Message-ID: <272088.c1868536180@nixpkgs.nixlore.dev>
In-Reply-To: <272088@nixpkgs.nixlore.dev>
References: <272088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272088#issuecomment-1868536180
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the only failing test is `mpvScripts.thumbnail.passthru.tests.scriptName-is-valid`

```
error: builder for '/nix/store/1viwby2r76v14qq7ic1kc6qq148ds750-mpvScripts.thumbnail.passthru.tests.scriptName-is-valid.drv' failed with exit code 1;
       last 1 log lines:
       > mpvScripts."thumbnail" does not contain a script named "mpv_thumbnail_script_{client_osc,server}.lua"
 ```


LGTM
