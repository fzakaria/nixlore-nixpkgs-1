From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcap: use correct cross golang cross compiler
Date: Mon, 13 Jan 2025 22:25:48 +0000
Message-ID: <373364.c2588351454@nixpkgs.nixlore.dev>
In-Reply-To: <373364@nixpkgs.nixlore.dev>
References: <373364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373364#issuecomment-2588351454
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is with the attributes being pulled out of go, e.g. GOOS. Those can't be spliced, can they?
