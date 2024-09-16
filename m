From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_coin3d_4.0.2_=E2=86=92_4.0.3?=
Date: Mon, 16 Sep 2024 13:06:31 +0000
Message-ID: <339784.c2352868831@nixpkgs.nixlore.dev>
In-Reply-To: <339784@nixpkgs.nixlore.dev>
References: <339784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339784#issuecomment-2352868831
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this update was made in 28000247e4ca9bc61ac60c66ff9f228df4d94c8b, but unfortunately there is currently a complaint about a hash mismatch that renders it unbuildable:

```
error: hash mismatch in fixed-output derivation '/nix/store/cryjqhbbc9kp0l9bil1pbxm7knc244vl-source.drv':
         specified: sha256-EeLfIu+InGy56zqjhbNle4hPjQmzwqzHA4ODBMjb9kg=
            got:    sha256-dUFmcUOdNc3ZFtr+Hnh3Q3OY/JA/WxmiRJiU2RFSSus=
```

@r-ryantm it seems like you may be responsible for the problematic update.  Thoughts?
