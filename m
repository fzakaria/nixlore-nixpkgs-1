From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace opencflite with CoreFoundation from Swift
Date: Fri, 03 May 2024 20:48:45 +0000
Message-ID: <308342.c2093742908@nixpkgs.nixlore.dev>
In-Reply-To: <308342@nixpkgs.nixlore.dev>
References: <308342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308342#issuecomment-2093742908
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to add that my objection is based on the name and potential to cause issues for Darwin. Moving swift-corelibs-foundation to the top-level (and `by-name` presumably) is not a bad idea in itself.

From what I can tell, making it build on Linux would involve more work than just dropping launchd. There are also patches for the Darwin build that would have to be made conditional. I also don’t know whether it would use objc4 or some other runtime.
