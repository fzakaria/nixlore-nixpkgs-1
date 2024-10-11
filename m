From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apple-sdk_15: init at 15.0
Date: Fri, 11 Oct 2024 08:03:46 +0000
Message-ID: <347862.c2406818948@nixpkgs.nixlore.dev>
In-Reply-To: <347862@nixpkgs.nixlore.dev>
References: <347862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347862#issuecomment-2406818948
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I just now figured out the script output. It’s a combination of both: it actually *is* grouped like I originally thought, but it’s listed by Xcode version, and Xcode 16.0 is the first version that shipped the macOS 15.0 SDK. Okay, phew, mystery solved. But hopefully we can still get a automated pipeline that can download the right catalogue and map the Xcode version to the appropriate SDK version.
