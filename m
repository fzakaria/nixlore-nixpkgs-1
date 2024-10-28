From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Mon, 28 Oct 2024 19:12:13 +0000
Message-ID: <308097.c2442416068@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2442416068
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So there is a fix for SteamVR not working with the latest unstable here https://github.com/NixOS/nixpkgs/pull/351928 . But this is _NOT_ related to this PR in any way, it is a different issue introduced in how fhs is handled (likely introduced here https://github.com/NixOS/nixpkgs/pull/341219 ). So we should go ahead and try to get this merged :)
