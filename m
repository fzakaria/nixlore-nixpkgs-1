From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: etcd: build failure
Date: Tue, 18 Mar 2025 14:57:45 +0000
Message-ID: <390588.c2733566939@nixpkgs.nixlore.dev>
In-Reply-To: <390588@nixpkgs.nixlore.dev>
References: <390588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390588#issuecomment-2733566939
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downgrading to go 1.23 seems to do the trick. Here's a PR: #390981
