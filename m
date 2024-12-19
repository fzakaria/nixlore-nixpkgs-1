From: "kwinz" <kwinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustdesk-server: Maintainer emails not working
Date: Thu, 19 Dec 2024 20:03:50 +0000
Message-ID: <366542.c2555677182@nixpkgs.nixlore.dev>
In-Reply-To: <366542@nixpkgs.nixlore.dev>
References: <366542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366542#issuecomment-2555677182
X-GitHub-Login: kwinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So what is the proper way to report issues with this derivation's metadata, such as when the supposed maintainer email address' inbox simply doesn't exist?


From the public nix-env record:

```
 nix-env -qaP rustdesk-server --meta --json
{
  "nixos.rustdesk-server": {
[...]
      "maintainers": [
        {
          "email": "me@gaelreyrol.dev",
          "github": "gaelreyrol",
          "githubId": 498465,
          "keys": [
            {
              "fingerprint": "3492 D8FA ACFF 4C5F A56E  50B7 DFB9 B69A 2C42 7F61"
            }
          ],
          "matrix": "@Zevran:matrix.org",
          "name": "Gaël Reyrol"
        },
        {
          "email": "43ngvg@masqt.com",
          "github": "tjni",
          "githubId": 3806110,
          "keys": [
            {
              "fingerprint": "4384 B8E1 299F C028 1641  7B8F EC30 EFBE FA7E 84A4"
            }
          ],
          "matrix": "@tni:matrix.org",
          "name": "Theodore Ni"
        }
      ],
[...]
}
```

There is no 43ngvg@masqt.com : `DNS Error: DNS type 'mx' lookup of masqt.com responded with code SERVFAIL`

Sorry for taking your time, I tried to resolve this over Matrix chat before but didn't receive any replies.
