From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] In-kernel Rust on Linux (Optional) (2nd Attempt)
Date: Wed, 17 Jan 2024 15:57:24 +0000
Message-ID: <272029.c1896105859@nixpkgs.nixlore.dev>
In-Reply-To: <272029@nixpkgs.nixlore.dev>
References: <272029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272029#issuecomment-1896105859
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why did this go to staging? I can see the rebuild count according to ofborg is _rather_ high, but rebuilding my own machine with it makes almost 0 rebuilds (so it doesn't affect linux_headers for example).

I think you answered yourself :P — the ofborg count is usually the thing we use for decisionmaking. The fact that it's faster to rebuild is a good thing but requires proving it before sending this to master and increase infra people work, I'd say. 

Is there any reason that waiting for staging is problematic on this one?
