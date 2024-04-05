From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libuv: 1.47.0 -> 1.48.0
Date: Fri, 05 Apr 2024 10:16:12 +0000
Message-ID: <287226.c2039423485@nixpkgs.nixlore.dev>
In-Reply-To: <287226@nixpkgs.nixlore.dev>
References: <287226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287226#issuecomment-2039423485
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also saw a test failure:

```
not ok 330 - thread_affinity
# exit code 134
# Output from process `thread_affinity`:
# Assertion failed in test/test-thread-affinity.c on line 73: cpumask[0] && "test must be run with cpu 0 affinity"
```
