From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arpack: use openblas on darwin; fix build; enable eigen
Date: Tue, 31 Dec 2024 15:12:32 +0000
Message-ID: <367594.r2526541874@nixpkgs.nixlore.dev>
In-Reply-To: <367594@nixpkgs.nixlore.dev>
References: <367594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367594#pullrequestreview-2526541874
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good – is there a reason not to default to Accelerate for Darwin though since apparently it’s what upstream defaults to and tests in CI? (And also maybe the last commit should be squashed into the first one given the different approach?)

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
