From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] element-desktop,electron: fix cross build
Date: Thu, 09 May 2024 14:53:43 +0000
Message-ID: <308196.r2048149715@nixpkgs.nixlore.dev>
In-Reply-To: <308196@nixpkgs.nixlore.dev>
References: <308196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308196#pullrequestreview-2048149715
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The chromium diff looks good to me.

Can't comment on the element-desktop change though, so maybe wait until one of them approves it as well.

Would be cool to merge this together with #310209 because that also rebuilds all of chromium and electron-source. That way, we could save some hydra resources :)

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
