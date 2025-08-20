From: "pfmephisto" <pfmephisto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zmk-studio: init at 0.3.1
Date: Wed, 20 Aug 2025 21:25:48 +0000
Message-ID: <400653.c3208133663@nixpkgs.nixlore.dev>
In-Reply-To: <400653@nixpkgs.nixlore.dev>
References: <400653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400653#issuecomment-3208133663
X-GitHub-Login: pfmephisto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was getting the following error tying to run this build under Wayland with the application crashing.

```Gdk-Message: 14:09:10.916: Error 71 (Protocol error) dispatching to Wayland display.```

Had to add `WEBKIT_DISABLE_COMPOSITING_MODE=1 WEBKIT_DISABLE_DMABUF_RENDERER=1` to the environment to resolve the issue. [_similar issue for reference_](https://github.com/zmkfirmware/zmk-studio/issues/144#issue-3195895402)
