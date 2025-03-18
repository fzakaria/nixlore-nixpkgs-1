From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: etcd: build failure
Date: Tue, 18 Mar 2025 14:36:48 +0000
Message-ID: <390588.c2733488531@nixpkgs.nixlore.dev>
In-Reply-To: <390588@nixpkgs.nixlore.dev>
References: <390588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390588#issuecomment-2733488531
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least, since that release, an issue was filed reporting that flaky test behaviour: https://github.com/etcd-io/etcd/issues/18576 they say it should've been fixed. Apparently this has started failing because go is on a newer version...
