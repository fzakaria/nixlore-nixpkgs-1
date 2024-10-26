From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {bintools-wrapper,cc-wrapper}: factor out Darwin SDK logic, allow paths relative to the Darwin SDK
Date: Sat, 26 Oct 2024 18:46:39 +0000
Message-ID: <351315.r2397319375@nixpkgs.nixlore.dev>
In-Reply-To: <351315@nixpkgs.nixlore.dev>
References: <351315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351315#pullrequestreview-2397319375
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I’ll defer to the testing done here. Regarding the Darwin flags changes, those LGTM. They’re essentially identical between cc-wrapper and bintools-wrapper, so it makes sense to consolidate them to `wrapper-common`.

Reviewed-by: reckenrode <reckenrode@users.noreply.github.com>
