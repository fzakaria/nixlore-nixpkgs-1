From: "applejag" <applejag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubecolor: 0.2.0 -> 0.2.2
Date: Thu, 25 Jan 2024 16:31:24 +0000
Message-ID: <283800.r1844166038@nixpkgs.nixlore.dev>
In-Reply-To: <283800@nixpkgs.nixlore.dev>
References: <283800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283800#pullrequestreview-1844166038
X-GitHub-Login: applejag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested and verified by running `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` that the following commands now works as expected:

```
kubecolor describe pod my-pod-with-events-12345

kubecolor get pods -w
```
