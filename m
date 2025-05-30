From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support `electron` on `x86_64-darwin`
Date: Fri, 30 May 2025 22:16:24 +0000
Message-ID: <296156.c2923617139@nixpkgs.nixlore.dev>
In-Reply-To: <296156@nixpkgs.nixlore.dev>
References: <296156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296156#issuecomment-2923617139
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The situation of electron on darwin affected electron based apps on darwin. I encountered some electron apps that build and run on my device with unsupportplatform enabled, but they won't install without unsupportedplatform enabled.
They include
+ podman-desktop
+ element-desktop
