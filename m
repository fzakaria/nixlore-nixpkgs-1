From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-data-server: drop unused pcre dependency
Date: Sat, 10 May 2025 20:36:02 +0000
Message-ID: <405971.c2869144842@nixpkgs.nixlore.dev>
In-Reply-To: <405971@nixpkgs.nixlore.dev>
References: <405971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405971#issuecomment-2869144842
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ayatana-indicator-datetime` is just flaky under system load and succeeded on a second attempt. the lomiri stuff depends on that.
