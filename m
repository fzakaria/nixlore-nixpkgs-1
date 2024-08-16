From: "codifryed" <codifryed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol.*: 1.3.0 -> 1.4.0
Date: Fri, 16 Aug 2024 13:21:51 +0000
Message-ID: <330480.c2293501200@nixpkgs.nixlore.dev>
In-Reply-To: <330480@nixpkgs.nixlore.dev>
References: <330480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330480#issuecomment-2293501200
X-GitHub-Login: codifryed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Basically the prefix where the current booted system's GPU drivers are located.

Thanks for the info @OPNA2608!

> Do you think it'd be fine to keep it as-is for now?

I do, as essentially NVidia GPU fan control will then continue to work as it did pre-1.4. To make any upstream changes would require a new patch version anyway. Note, that the following 1.4 NVidia GPU features are NVML bound and will not be available:
- Display of various Clock Frequencies
- Independent fan controls (on supporting cards)
- Reduced overhead & improved fault tolerance (Using the C API is much more efficient than the CLI Utils)

Nothing breaking though. 👍🏼
