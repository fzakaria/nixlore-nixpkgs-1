From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet-sdk: cross-platform publishing from macOS is broken
Date: Mon, 28 Apr 2025 12:47:22 +0000
Message-ID: <400862.c2835131950@nixpkgs.nixlore.dev>
In-Reply-To: <400862@nixpkgs.nixlore.dev>
References: <400862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400862#issuecomment-2835131950
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can confirm it fixes the issue for me, thank you! When can it be expected to be merged?

Thanks for testing.  I just need to finish running all the tests (`passthru.tests`).  My first attempt broke publishing on older versions of the SDK, which was only caught in the tests.

Should be today if nothing else is broken.
