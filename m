From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimir: Fix Darwin builds.
Date: Tue, 15 Apr 2025 21:15:44 +0000
Message-ID: <398755.c2807537722@nixpkgs.nixlore.dev>
In-Reply-To: <398755@nixpkgs.nixlore.dev>
References: <398755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398755#issuecomment-2807537722
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think disabling [cgo](https://pkg.go.dev/cmd/cgo) is a bit different since it prevents C calls, thus removing the C standard library deps?
