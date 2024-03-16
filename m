From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-03-13
Date: Sat, 16 Mar 2024 18:50:41 +0000
Message-ID: <295458.c2002086527@nixpkgs.nixlore.dev>
In-Reply-To: <295458@nixpkgs.nixlore.dev>
References: <295458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295458#issuecomment-2002086527
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened a separate PR here that should fix debugpy 1.8.1 by adding numpy: https://github.com/NixOS/nixpkgs/pull/296478, and also more generally disable attach_pid tests without completely disabling the test suite.
