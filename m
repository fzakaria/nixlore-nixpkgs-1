From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_`libfprint-2-tod1-broadcom`_5.12.018_?= =?utf-8?q?=E2=86=92_6.1.26?=
Date: Fri, 13 Jun 2025 14:29:42 +0000
Message-ID: <343133.c2970588198@nixpkgs.nixlore.dev>
In-Reply-To: <343133@nixpkgs.nixlore.dev>
References: <343133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343133#issuecomment-2970588198
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sunsetkookaburra: Happy to hear that this helped bringing you to NixOS 😄.

Sorry for the late response, I just did not yet have the time to take a closer look. I haven't used the Linux system with the fingerprint driver in a while, but I remember that sometimes there were some issues with it when waking from sleep, which is probably what you're describing.

Did you submit a bug report upstream and – if so – can you link it here? I'll keep an eye out in case they fix this.

Until then, I'll try to find some time to update the driver anyway. I may also just use `ubuntu/latest` branch instead of `jammy`, don't remember exactly why I went with the latter right now… I'll play around on my device to see whether I can incorporate something like your fix in a more compatible way, we'll see…
