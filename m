From: "tharakadesilva" <tharakadesilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xcrun breaks interactive applications
Date: Thu, 16 Jan 2025 23:56:42 +0000
Message-ID: <358795.c2597146755@nixpkgs.nixlore.dev>
In-Reply-To: <358795@nixpkgs.nixlore.dev>
References: <358795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358795#issuecomment-2597146755
X-GitHub-Login: tharakadesilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apple's `xcrun` and `xcodebuild` are non-free, but they're also not available publicly. The only source we have is the one we're using, which is a third party reimplementation.

Thanks for the explanation, but is there a way to use the `xcrun` binary that comes with Xcode / command line tools instead of the open-sourced version? Is there some linking magic that I could leverage for this?
