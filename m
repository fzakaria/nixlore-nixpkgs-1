From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owi: init at 0.2-unstable-2025-05-05
Date: Wed, 02 Jul 2025 16:02:49 +0000
Message-ID: <414133.c3028422676@nixpkgs.nixlore.dev>
In-Reply-To: <414133@nixpkgs.nixlore.dev>
References: <414133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414133#issuecomment-3028422676
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl these tests won't pass until I have packaged a library called frama-c. It is fairly involved and does not build using buildDunePackage. Is it worth packaging just for the tests? As far as I can tell, the package works in its current state.
