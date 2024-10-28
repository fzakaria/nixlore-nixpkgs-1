From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: add TLS ALPN challenge
Date: Mon, 28 Oct 2024 23:23:48 +0000
Message-ID: <340136.c2442857467@nixpkgs.nixlore.dev>
In-Reply-To: <340136@nixpkgs.nixlore.dev>
References: <340136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340136#issuecomment-2442857467
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good, but I just had one question..

`no built-in systemd mechanism to pause certain services for the time another one runs`

This is by definition what `Before` and `After` do in the context of `Type=oneshot` services. Looking at the first iteration of the commit, I'm wondering did you get a chance to test one of those options before going in on `OnSuccess`/`OnFailure`?
