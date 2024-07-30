From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia vaapi drivers accessing wrong device
Date: Tue, 30 Jul 2024 16:43:43 +0000
Message-ID: <324553.c2258778609@nixpkgs.nixlore.dev>
In-Reply-To: <324553@nixpkgs.nixlore.dev>
References: <324553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324553#issuecomment-2258778609
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me the real issue is the browser that cannot use webgpu in a `sync` setup, which iirc is supposed to be automatic

At this point I'd need an example of a system where this is working as you're describing it so we can inspect how it is configured. You've shown that libva works if it is called with the nvidia drm node, so the reason it isn't being selected is a runtime issue.
