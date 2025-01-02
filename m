From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: Request reviews from changed package maintainers
Date: Thu, 02 Jan 2025 21:40:53 +0000
Message-ID: <366046.c2568415032@nixpkgs.nixlore.dev>
In-Reply-To: <366046@nixpkgs.nixlore.dev>
References: <366046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366046#issuecomment-2568415032
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A different failure mode in https://github.com/NixOS/nixpkgs/actions/runs/12588895670/job/35088361244
```

Run # Get all currently set rebuild labels
gh: Review cannot be requested from pull request author. (HTTP 422)
{"message":"Review cannot be requested from pull request author.","documentation_url":"https://docs.github.com/rest/pulls/review-requests#request-reviewers-for-a-pull-request","status":"422"}
```
