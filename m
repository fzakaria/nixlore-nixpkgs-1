From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typesense: 0.25.1 -> 0.25.2
Date: Fri, 05 Jan 2024 19:57:12 +0000
Message-ID: <278834.c1879189602@nixpkgs.nixlore.dev>
In-Reply-To: <278834@nixpkgs.nixlore.dev>
References: <278834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278834#issuecomment-1879189602
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failure is just a small timing issue where the curl command is executed too early. I'll PR a fix for the test later, so this PR is good to go.
