From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/labels: add bottleneck for throttling
Date: Tue, 17 Jun 2025 12:14:04 +0000
Message-ID: <417512.c2980141417@nixpkgs.nixlore.dev>
In-Reply-To: <417512@nixpkgs.nixlore.dev>
References: <417512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417512#issuecomment-2980141417
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing that is not taken into account is the artifact download, because it happens via the separate `artifactClient` and thus doesn't use the limiter. I'll look into that again, but I think it's not possible to share the octokit instance for both :/.

Yet another reason that suggests we ought to use an approach that doesn't need the artifact download... though I suppose downloading the diff is an equivalent number of requests.
