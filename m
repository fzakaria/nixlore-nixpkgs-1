From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-design-demo: init at unstable-2024-01-08
Date: Thu, 04 Jan 2024 21:38:06 +0000
Message-ID: <266376.r1805002472@nixpkgs.nixlore.dev>
In-Reply-To: <266376@nixpkgs.nixlore.dev>
References: <266376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266376#pullrequestreview-1805002472
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I got this error when building:
```
error: The `!include` directive has been stabilized as `import`
```
The error is added in Just 1.18 (released 2023-12-24).
