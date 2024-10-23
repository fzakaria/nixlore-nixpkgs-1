From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] janus-gateway: fix build, 1.2.3 -> 1.2.4
Date: Wed, 23 Oct 2024 14:45:04 +0000
Message-ID: <350103.r2389022919@nixpkgs.nixlore.dev>
In-Reply-To: <350103@nixpkgs.nixlore.dev>
References: <350103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350103#pullrequestreview-2389022919
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Force-pushed small typo fix for the comment, added reformat, by-name migration and version bump while we are at it. Unfortunately the new version with the included fix mentioned in the upstream issue doesn't fix the build for us.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
