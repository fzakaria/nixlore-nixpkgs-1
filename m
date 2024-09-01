From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: disable update notification
Date: Sun, 01 Sep 2024 19:20:28 +0000
Message-ID: <338703.r2274473845@nixpkgs.nixlore.dev>
In-Reply-To: <338703@nixpkgs.nixlore.dev>
References: <338703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338703#pullrequestreview-2274473845
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am not sure if I have even seen the update available notification on Linux? Are you seeing this on Darwin? 

Regardless I think there is a policy that we could turn on to disable auto updates via `programs.chromium`.

https://chromeenterprise.google/policies/#DeviceAutoUpdateDisabled
