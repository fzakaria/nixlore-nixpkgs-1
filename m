From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/backport: cancel concurrent runs
Date: Fri, 13 Jun 2025 10:34:11 +0000
Message-ID: <414800.c2969897714@nixpkgs.nixlore.dev>
In-Reply-To: <414800@nixpkgs.nixlore.dev>
References: <414800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414800#issuecomment-2969897714
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This didn't work too well, yet:
- In #412688 I added two labels, thus it ran twice - but it also posted another set of comments :/
- The run was cancelled - but still tried to push and posted comments: https://github.com/NixOS/nixpkgs/actions/runs/15632399091
