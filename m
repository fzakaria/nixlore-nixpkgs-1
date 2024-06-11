From: "jcelerier" <jcelerier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossia-score: init at 3.2.3
Date: Tue, 11 Jun 2024 20:12:08 +0000
Message-ID: <315409.c2161531058@nixpkgs.nixlore.dev>
In-Reply-To: <315409@nixpkgs.nixlore.dev>
References: <315409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315409#issuecomment-2161531058
X-GitHub-Login: jcelerier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  ossia-score, ossia-score.passthru.tests on aarch64-darwin Queued — Waiting to run this check...

idk why it's queued, it should definitely not try running on Darwin at this point (likely this can work too but with some adaptations on the packages)
