From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcachefs-tools: 1.4.1 -> 1.7.0
Date: Thu, 25 Apr 2024 03:06:10 +0000
Message-ID: <304761.c2076268457@nixpkgs.nixlore.dev>
In-Reply-To: <304761@nixpkgs.nixlore.dev>
References: <304761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304761#issuecomment-2076268457
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Test failure on x86_64-linux should probably be investigated. Is it just racy perhaps?

When I ran the test locally it did not actually "fail", it tested everything including in a VM, but then it took a lot of time at the finishing stage, [leading to the timeout](https://github.com/NixOS/nixpkgs/pull/304761/checks?check_run_id=24206442471).
