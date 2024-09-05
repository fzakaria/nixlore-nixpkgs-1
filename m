From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edencommon: patch to increase test discovery timeout
Date: Thu, 05 Sep 2024 12:57:52 +0000
Message-ID: <339781.c2331616031@nixpkgs.nixlore.dev>
In-Reply-To: <339781@nixpkgs.nixlore.dev>
References: <339781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339781#issuecomment-2331616031
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made conditional on platform to avoid this having to go to `staging`, since it seems to only be flaky on one platform for now anyway.
