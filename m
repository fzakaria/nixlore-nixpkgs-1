From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/java: No bashisms in `environment.shellInit` script
Date: Sat, 30 Nov 2024 22:53:01 +0000
Message-ID: <294121.r2471235726@nixpkgs.nixlore.dev>
In-Reply-To: <294121@nixpkgs.nixlore.dev>
References: <294121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294121#pullrequestreview-2471235726
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Lgtm. Reasoning is sound and makes sense, because `source` isn't in the POSIX specification. Thank you!

(Aside: Pinging `@NixOS/java` works in the future; the owners bot should also ping the team in PRs which are based on a newer `master`.)

Reviewed-by: tomodachi94 <tomodachi94@users.noreply.github.com>
