From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: pass check-related args whenever specified
Date: Thu, 23 Jan 2025 09:50:00 +0000
Message-ID: <376060.c2609351991@nixpkgs.nixlore.dev>
In-Reply-To: <376060@nixpkgs.nixlore.dev>
References: <376060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376060#issuecomment-2609351991
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To achieve the effect, wouldn't we need to guard this on `separateChecks` somehow?

The original PR was an initial effort for #272177, but it was unfortunately closed due to author burnout.

It is more practical to re-work the guard if someone wants to pick up the automatic-passthru-test work.
