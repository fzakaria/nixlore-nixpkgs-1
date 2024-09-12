From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picocom: support aarch64 darwin high baud rate
Date: Thu, 12 Sep 2024 12:57:01 +0000
Message-ID: <341287.r2300225077@nixpkgs.nixlore.dev>
In-Reply-To: <341287@nixpkgs.nixlore.dev>
References: <341287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341287#pullrequestreview-2300225077
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM in principle. The upstream repository hasn’t been touched in 6 years and this commit has been merged into the https://gitlab.com/wsakernel/picocom fork. Fedora, OpenSUSE, and Buildroot have switched to the fork; perhaps we should too in lieu of potentially adding patches forever.
