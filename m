From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mongodb-7_0: init at 7.0.12
Date: Sat, 10 Aug 2024 16:48:42 +0000
Message-ID: <333258.c2282207244@nixpkgs.nixlore.dev>
In-Reply-To: <333258@nixpkgs.nixlore.dev>
References: <333258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333258#issuecomment-2282207244
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s failing inside the SpiderMonkey (mozjs) build. I bet it would go better if we could use our packaged SpiderMonkey instead. Do you know if the build system has an option for that, like it does for other system libraries?
