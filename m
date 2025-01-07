From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glog: disable broken test
Date: Tue, 07 Jan 2025 21:05:01 +0000
Message-ID: <371915.c2576217860@nixpkgs.nixlore.dev>
In-Reply-To: <371915@nixpkgs.nixlore.dev>
References: <371915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371915#issuecomment-2576217860
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think just unconditionally disabling the test would be better (as long as downstream packages do in fact work).
