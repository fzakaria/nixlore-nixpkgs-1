From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-agent: 0.41.0 -> 0.41.1
Date: Sun, 09 Jun 2024 16:18:55 +0000
Message-ID: <318063.c2156685271@nixpkgs.nixlore.dev>
In-Reply-To: <318063@nixpkgs.nixlore.dev>
References: <318063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318063#issuecomment-2156685271
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could cherry-pick the upstream OpenTelemetry version bump commit on top of `0.40.5` though.

We would have to cherry-pick https://github.com/grafana/agent/pull/6725 and https://github.com/grafana/agent/pull/6940 (https://github.com/grafana/agent/pull/6945), which I don't think is all that viable anymore.

CVE-2024-36129 isn't that bad imho, so /shrug
