From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook: 0.4.47 -> 0.4.48
Date: Wed, 02 Apr 2025 14:26:00 +0000
Message-ID: <395379.r2736476265@nixpkgs.nixlore.dev>
In-Reply-To: <395379@nixpkgs.nixlore.dev>
References: <395379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395379#pullrequestreview-2736476265
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@trofi could you please rebase to the master? The `cargoDeps = rustPlatform.fetchCargoVendor` section was replaced recently in https://github.com/NixOS/nixpkgs/commit/b6fb91950c34fe6eacd7c3afca74f7a638374d4f#diff-64d1380ec3303cb8cd9ce46eb90a204132598d5e0597529ab56fba4d63c264b5
