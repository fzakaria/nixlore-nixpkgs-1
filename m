From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-agent: 0.41.0 -> 0.41.1
Date: Fri, 07 Jun 2024 20:10:31 +0000
Message-ID: <318063.c2155481228@nixpkgs.nixlore.dev>
In-Reply-To: <318063@nixpkgs.nixlore.dev>
References: <318063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318063#issuecomment-2155481228
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@katexochen you added the backport label, but this cannot be backported.

`24.05` is on `0.40.5` and `0.41.0` had breaking changes.

We could cherry-pick the upstream OpenTelemetry version bump commit on top of `0.40.5` though.
