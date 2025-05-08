From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slack: 4.42.120 -> 4.44.59
Date: Thu, 08 May 2025 09:13:10 +0000
Message-ID: <404906.r2824386193@nixpkgs.nixlore.dev>
In-Reply-To: <404906@nixpkgs.nixlore.dev>
References: <404906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404906#pullrequestreview-2824386193
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

True, good catch. Let's please use separate commits for the different changes:
1. slack: 4.42.120 -> 4.44.59
2. slack: remove redundant conditional, replace -> replace-fail
3. slack: autoformat
