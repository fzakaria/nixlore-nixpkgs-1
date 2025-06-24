From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Vulkan 1.4.313
Date: Tue, 24 Jun 2025 13:13:17 +0000
Message-ID: <404696.c3000446060@nixpkgs.nixlore.dev>
In-Reply-To: <404696@nixpkgs.nixlore.dev>
References: <404696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404696#issuecomment-3000446060
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to my bisect 7a66c7d7480b417896d45e188f56d176a1d1534e or
ffde3c74d31da56960d7e42e2b01851e9079f496 broke `haskellPackages.gpu-vulkan-middle`. I'll report this issue upstream, probably just needs some adjustment.

I'm wondering if we can find a way to keep an eye on this and related packages so we notice such regressions quicker. Note that we shouldn't block merging on these bindings since maintenance has been spotty (if I recall correctly), but it would be nice if we could immediately contact upstream about any issues.

Reference https://github.com/YoshikuniJujo/gpu-vulkan-middle/issues/10.
