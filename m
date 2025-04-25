From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-go: 0.25.2 -> 0.25.3
Date: Fri, 25 Apr 2025 01:53:04 +0000
Message-ID: <400039.c2829201026@nixpkgs.nixlore.dev>
In-Reply-To: <400039@nixpkgs.nixlore.dev>
References: <400039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400039#issuecomment-2829201026
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[some tests](https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/14655120985/job/41128730006) failed on darwin


```
panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
```

most likely due to `__darwinAllowLocalNetworking` not being set to true
