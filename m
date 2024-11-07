From: "camelpunch" <camelpunch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waagent: fix build
Date: Thu, 07 Nov 2024 16:09:08 +0000
Message-ID: <354183.c2462630805@nixpkgs.nixlore.dev>
In-Reply-To: <354183@nixpkgs.nixlore.dev>
References: <354183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354183#issuecomment-2462630805
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the original derivation mentions, the upstream GitHub workflow tests against several ancient versions of Python, and 39 is (still) the most recent.
