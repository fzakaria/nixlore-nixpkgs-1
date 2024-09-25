From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: init at 4.0.2
Date: Wed, 25 Sep 2024 12:06:02 +0000
Message-ID: <339059.r2328032812@nixpkgs.nixlore.dev>
In-Reply-To: <339059@nixpkgs.nixlore.dev>
References: <339059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339059#pullrequestreview-2328032812
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Running it on x86_64-linux in an x11 wm results in a black window, it prints the following:
`[ERROR:flutter/runtime/dart_vm_initializer.cc(41)] Unhandled Exception: MissingPlatformDirectoryException(Unable to get application documents directory)`
I made sure `~/Documents` exists, I'll troubleshoot this later.

Apart from the update script, code lgtm.

Also 4.0.2 got released recently.
