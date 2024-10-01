From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: Restrict test execution inside nixosTests for Linux devices
Date: Tue, 01 Oct 2024 21:19:12 +0000
Message-ID: <345722.c2387095340@nixpkgs.nixlore.dev>
In-Reply-To: <345722@nixpkgs.nixlore.dev>
References: <345722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345722#issuecomment-2387095340
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be for sure the best solution, however I don't have access for the Darwin. So, I believe that someone using this operating system will need to work on that.

Meanwhile, I think that this should not forbid the value of this pull request, as this solves a real problem and other derivations do the same already.
