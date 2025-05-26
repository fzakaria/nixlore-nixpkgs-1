From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] roc: init at alpha3
Date: Mon, 26 May 2025 22:04:17 +0000
Message-ID: <387308.c2910689312@nixpkgs.nixlore.dev>
In-Reply-To: <387308@nixpkgs.nixlore.dev>
References: <387308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387308#issuecomment-2910689312
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes you should use patchelf for those, and the test phase too, based on Nixpkgs conventions.
