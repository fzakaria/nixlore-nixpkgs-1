From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentelemetry-collector-contrib: 0.87.0 -> 0.96.0
Date: Mon, 11 Mar 2024 12:25:01 +0000
Message-ID: <281809.c1988322456@nixpkgs.nixlore.dev>
In-Reply-To: <281809@nixpkgs.nixlore.dev>
References: <281809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281809#issuecomment-1988322456
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've asked for help upstream and it seems that the tests we're running here are deprecated: https://github.com/open-telemetry/opentelemetry-collector-contrib/issues/31678

I've added a `doCheck = false`, since we were only running the tests inside `cmd/otelcontribcol` anyways. I don't have time to get the other tests working, so if this is not acceptable then I'll just close this PR


I've also bumped to the latest 0.96.0
