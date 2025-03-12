From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openmpi: fix wrapperData on darwin platform
Date: Wed, 12 Mar 2025 15:31:51 +0000
Message-ID: <389036.c2718284214@nixpkgs.nixlore.dev>
In-Reply-To: <389036@nixpkgs.nixlore.dev>
References: <389036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389036#issuecomment-2718284214
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are having issues with building multiple packages together, try: `nixpkgs-review --build-args '--cores 2 --max-jobs 1'`
