From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport release-23.11] appflowy: 0.3.8. -> 0.5.4
Date: Mon, 06 May 2024 02:54:50 +0000
Message-ID: <303905.c2095110080@nixpkgs.nixlore.dev>
In-Reply-To: <303905@nixpkgs.nixlore.dev>
References: <303905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303905#issuecomment-2095110080
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reviewed the release notes from 3.8 to 5.4. The only breaking change here I see is the upgrade to Flutter 3.19.0 introduced in [5.0](https://github.com/AppFlowy-IO/AppFlowy/releases/tag/0.5.0) release. Even with that it does successfully compile on Flutter 16, the current version on stable-23.11. Running the binary works, though I have not tested extensively.

The other changes are harmless bug fixes and new features.

Major version bump in stable is still pretty grey area, browsers and apps like Discord do enjoy major bumps and they are backported to stable without any issues.

Given the breaking changes introduced in 5.0, I think we can only afford a bump to 4.9. While [4.0](https://github.com/AppFlowy-IO/AppFlowy/releases/tag/0.4.0) may seem like a major release, it and subsequent updates have non breaking changes, and bug fixes.
