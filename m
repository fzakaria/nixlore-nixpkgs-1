From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ieda: init at 0-unstable-2024-10-11
Date: Mon, 25 Nov 2024 02:59:56 +0000
Message-ID: <338769.c2496576150@nixpkgs.nixlore.dev>
In-Reply-To: <338769@nixpkgs.nixlore.dev>
References: <338769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338769#issuecomment-2496576150
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does not build on Darwin.

@FliegendeWurst Sorry! Do not have much time to make Darwin build work yet. Considering that upstream does not list Darwin as a supported platform, we'd probably need more patches to make it work. Would it be okay to just mark Darwin as an unsupported platform for now until someone's willing to work on it?
