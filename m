From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-agent: add passthru.updateScript, 0.39.2 -> 0.40.2
Date: Tue, 05 Mar 2024 22:39:57 +0000
Message-ID: <292122.c1979758248@nixpkgs.nixlore.dev>
In-Reply-To: <292122@nixpkgs.nixlore.dev>
References: <292122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292122#issuecomment-1979758248
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli this is now ready to review.
Upstream introduced a bug in `0.40.0` which our VM test caught.
A fix for it has been released in `0.40.2` and this PR has been updated accordingly.

See https://github.com/grafana/agent/issues/6548
