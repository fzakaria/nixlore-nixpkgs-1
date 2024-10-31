From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xar: fix Linux build on staging-next
Date: Thu, 31 Oct 2024 00:44:18 +0000
Message-ID: <352507.c2448756476@nixpkgs.nixlore.dev>
In-Reply-To: <352507@nixpkgs.nixlore.dev>
References: <352507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352507#issuecomment-2448756476
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can not judge the contents of the patch in detail, but the approach for avoiding rebuilds seems fine.
Just don't forget to make another PR to remove the conditionals in staging.
