From: "johngalt" <johngalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libplacebo: fails to compile shader on vulkan
Date: Sun, 01 Jun 2025 01:31:40 +0000
Message-ID: <412382.c2926255477@nixpkgs.nixlore.dev>
In-Reply-To: <412382@nixpkgs.nixlore.dev>
References: <412382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412382#issuecomment-2926255477
X-GitHub-Login: johngalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm this breaks moonlight-qt, which also relies on libplacebo to render video. Using an overlay to revert back to 7.349.0 fixes the issue as well.
