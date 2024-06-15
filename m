From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: vulkan is not an allowed implementation
Date: Sat, 15 Jun 2024 17:42:29 +0000
Message-ID: <320030.c2170415238@nixpkgs.nixlore.dev>
In-Reply-To: <320030@nixpkgs.nixlore.dev>
References: <320030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320030#issuecomment-2170415238
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's fair, though if I'm following the [upstream issue](https://chromium-review.googlesource.com/c/chromium/src/+/5568860/3#message-d16a4ab8c83863a64d94b89b7f17df93b0de67bf) correctly, it was reverted due to failing [Lacros tests](https://issuetracker.google.com/issues/343754367) (Chrome OS-related).

Given the patch is a no-op unless the Vulkan CLI flag is passed, it'd be nice to have or some other way to test.
