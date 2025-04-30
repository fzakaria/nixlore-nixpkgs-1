From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] chromium,chromedriver: 135.0.7049.114 -> 136.0.7103.59
Date: Wed, 30 Apr 2025 21:36:16 +0000
Message-ID: <403117.c2843338917@nixpkgs.nixlore.dev>
In-Reply-To: <403117@nixpkgs.nixlore.dev>
References: <403117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403117#issuecomment-2843338917
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~~bash
# nix-build -A stable nixos/tests/chromium.nix --system x86_64-linux
/nix/store/5qjg12mrz13k8n41f7bg5dbgbjdvq1jy-vm-test-run-chromium-stable

# nix-build -A stable nixos/tests/chromium.nix --system aarch64-linux
/nix/store/bixq827jiwf6bl2chid0v82rafzyswd1-vm-test-run-chromium-stable
~~~
