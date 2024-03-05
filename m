From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chromium: add the ability to set initial preferences
Date: Tue, 05 Mar 2024 16:13:30 +0000
Message-ID: <293251.r1917429944@nixpkgs.nixlore.dev>
In-Reply-To: <293251@nixpkgs.nixlore.dev>
References: <293251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293251#pullrequestreview-1917429944
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM :)

I usually don't review changes to the `nixos/chromium` module, but this is an exception because it touches the `chromium` derivation itself as well.

I will start a run of `nixpkgs-review` on this PR shortly, just to make sure there isn't some obscure electron version that fails to compile because of this newly added change.

Especially because `electron` does not even support this feature.

Will comment (and maybe merge) after `nixpkgs-review` is done compiling.

Thank you for your contribution :)

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
