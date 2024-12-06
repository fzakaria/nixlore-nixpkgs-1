From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: remove ofborg maintainer ping workaround, use CODEOWNERS
Date: Fri, 06 Dec 2024 19:42:01 +0000
Message-ID: <362543.c2524029752@nixpkgs.nixlore.dev>
In-Reply-To: <362543@nixpkgs.nixlore.dev>
References: <362543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362543#issuecomment-2524029752
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure the backport to 24.05 is a good idea. Do we even have `ci/OWNERS` there? Since it'll only be relevant for another few weeks, let's just do 24.11.
