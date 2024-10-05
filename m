From: "edhemphill" <edhemphill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron apps don't launch: Cannot find target for triple amdgcn
Date: Sat, 05 Oct 2024 13:01:06 +0000
Message-ID: <340196.c2395050711@nixpkgs.nixlore.dev>
In-Reply-To: <340196@nixpkgs.nixlore.dev>
References: <340196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340196#issuecomment-2395050711
X-GitHub-Login: edhemphill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the link above and then to another forum, I found that this works for me:

```LIBVA_DRIVER_NAME="vdpau" code``` For instance. 

Would love an explanation of what this env var does in comparison to above thread.

Interestingly, latest chromium build worked fine in Ubuntu 24.04 for instance (w/ amdgpu) but Chrome official Google release did not. VS Code broken. Basically any electron junk broken and I guess anything using Blink ? 

But Slack worked - which is also electron. Maybe they disable GPU acceleration in their build?
