From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] horizon-eda: fix build
Date: Tue, 26 Nov 2024 14:03:53 +0000
Message-ID: <358910.c2500888001@nixpkgs.nixlore.dev>
In-Reply-To: <358910@nixpkgs.nixlore.dev>
References: <358910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358910#issuecomment-2500888001
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking into separate commits I noticed 6b889c975d16c007bb302e5256aa994c2ed150a6 has some changes that are just formatting and not directly related to the build failure fix. I'd suggest to move those changes into the other nixfmt commit.
