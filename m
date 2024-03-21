From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsv: init at 0.131.1
Date: Thu, 21 Mar 2024 16:04:17 +0000
Message-ID: <296424.c2012795125@nixpkgs.nixlore.dev>
In-Reply-To: <296424@nixpkgs.nixlore.dev>
References: <296424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296424#issuecomment-2012795125
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tweaked `buildFeatures` for darwin just enough to get this to work. Hydra still times out but I can confirm this builds and runs on x86_64-darwin.
