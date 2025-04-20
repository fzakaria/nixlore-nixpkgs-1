From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-24.11] nodejs_20: fix test failure on darwin on latest MacOS 15.4
Date: Sun, 20 Apr 2025 20:49:36 +0000
Message-ID: <400290.c2817334871@nixpkgs.nixlore.dev>
In-Reply-To: <400290@nixpkgs.nixlore.dev>
References: <400290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400290#issuecomment-2817334871
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Building https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/14557788434

Looks like this has timed out: `The job running on runner GitHub Actions 16 has exceeded the maximum execution time of 360 minutes.`

I wonder if it'd make sense to split this as only nodejs_20 causes mass rebuilds, and landing this on staging won't fix the stable builds until the next iteration 🤔
