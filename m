From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ananicy: fix eval when hardened kernel is used with ananicy-cpp
Date: Tue, 03 Dec 2024 11:44:10 +0000
Message-ID: <361172.c2514324277@nixpkgs.nixlore.dev>
In-Reply-To: <361172@nixpkgs.nixlore.dev>
References: <361172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361172#issuecomment-2514324277
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That test is broken because of https://github.com/NixOS/nixpkgs/pull/354738, which already got reverted
