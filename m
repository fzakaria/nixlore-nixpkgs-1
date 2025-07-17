From: "hekazu" <hekazu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmc-cli: fix tests with Darwin sandbox
Date: Thu, 17 Jul 2025 20:46:01 +0000
Message-ID: <424389.c3085421264@nixpkgs.nixlore.dev>
In-Reply-To: <424389@nixpkgs.nixlore.dev>
References: <424389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424389#issuecomment-3085421264
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, strange that `all_integration_tests` has started passing all of a sudden. Oh well, we'll have to chalk the need to disable these tests up to Darwin quirks then. Thank you for checking!
