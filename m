From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `arrow-cpp` build failure on x86_64-linux as of `fb15daf1`
Date: Tue, 30 Jan 2024 07:52:16 +0000
Message-ID: <284878.c1916257140@nixpkgs.nixlore.dev>
In-Reply-To: <284878@nixpkgs.nixlore.dev>
References: <284878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284878#issuecomment-1916257140
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that other builds that run in parallel on the same host cause some flakiness in the tests. Hydra hasn't had any trouble building arrow in the past couple of weeks.
