From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6.qtwebengine: fix build on darwin, disable metal shader compilation
Date: Thu, 28 Nov 2024 08:28:08 +0000
Message-ID: <359755.c2505524298@nixpkgs.nixlore.dev>
In-Reply-To: <359755@nixpkgs.nixlore.dev>
References: <359755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359755#issuecomment-2505524298
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIRC @niklaskorz (?) got as far as you previously. The Bluetooth thing seemed like it might be a compiler version issue (maybe try on `staging` with LLVM 19?) or an SDK version issue, but I don’t have any particular insight beyond that.

My only encounter with the Metal shader compiler was in the context of zed-editor (not chromium), which I also solved by contributing runtime (instead of build time) shader compilation as an optional flag: https://github.com/zed-industries/zed/pull/7148/commits/6dca6093b25c9f23300a7ea37ee324edeea31409
