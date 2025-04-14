From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.growPartition: fix unit crashing for encrypted devices
Date: Mon, 14 Apr 2025 18:38:44 +0000
Message-ID: <398635.c2802608533@nixpkgs.nixlore.dev>
In-Reply-To: <398635@nixpkgs.nixlore.dev>
References: <398635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398635#issuecomment-2802608533
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay but that only solves half of the problem. You also need code to resize the LUKS container.
