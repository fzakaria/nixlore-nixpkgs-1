From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inkscape: 1.3.2 -> 1.4
Date: Thu, 24 Oct 2024 09:14:37 +0000
Message-ID: <348253.c2434731479@nixpkgs.nixlore.dev>
In-Reply-To: <348253@nixpkgs.nixlore.dev>
References: <348253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348253#issuecomment-2434731479
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also seems that the following tests fail on aarch64-darwin:

```
bezier-test (Failed)
ellipse-test (Failed)
```

Honestly if tests are written so badly that even breathing on them causes them to fail maybe it would be easier to just disable them all together, IDK.
