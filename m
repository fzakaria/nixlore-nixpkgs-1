From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabridge: build with wine stable
Date: Sun, 06 Apr 2025 18:55:08 +0000
Message-ID: <396625.c2781563902@nixpkgs.nixlore.dev>
In-Reply-To: <396625@nixpkgs.nixlore.dev>
References: <396625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396625#issuecomment-2781563902
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i see, yabridge doesn't need wine-staging _to build_, but it does need wine-staging _to run_. if we build it with wine stable we need to substitute wine-stable with wine-staging in the output.
