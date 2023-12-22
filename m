From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ovn/ovn-lts: init at 23.09.1/22.03.5, openvswitch*: improve checks
Date: Fri, 22 Dec 2023 16:13:44 +0000
Message-ID: <275850.r1794653075@nixpkgs.nixlore.dev>
In-Reply-To: <275850@nixpkgs.nixlore.dev>
References: <275850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275850#pullrequestreview-1794653075
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `ovn` worked on the first try, but with `ovn-lts` I'm on build 5 now, and I'm always seeing flaky tests.

Wondering whether they resolved the flakyness between lts and mainline, or if I just got lucky.
