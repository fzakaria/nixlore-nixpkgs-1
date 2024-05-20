From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.elevenlabs: init at 1.2.2
Date: Mon, 20 May 2024 15:05:47 +0000
Message-ID: <313087.r2066420203@nixpkgs.nixlore.dev>
In-Reply-To: <313087@nixpkgs.nixlore.dev>
References: <313087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313087#pullrequestreview-2066420203
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream repo contains [tests](https://github.com/elevenlabs/elevenlabs-python/tree/main/tests). Could you please give it a try with using the source from GitHub (`fetchFromGitHub`) and `pytestCheckHook`.
