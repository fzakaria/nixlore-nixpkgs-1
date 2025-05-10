From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nvidia-container-toolkit: minor fixups
Date: Sat, 10 May 2025 17:41:39 +0000
Message-ID: <405919.r2830970292@nixpkgs.nixlore.dev>
In-Reply-To: <405919@nixpkgs.nixlore.dev>
References: <405919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405919#pullrequestreview-2830970292
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the contribution @christoph-heiss! In general, it LGTM. Can you share the configuration you had to add to register the new runtime in k3s and how you deployed the k8s-device-plugin? I would be glad to reproduce, document it and possibly improve the NixOS logic to do this automatically.
