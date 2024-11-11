From: "camelpunch" <camelpunch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waagent: fix build
Date: Mon, 11 Nov 2024 10:30:00 +0000
Message-ID: <354183.c2467807247@nixpkgs.nixlore.dev>
In-Reply-To: <354183@nixpkgs.nixlore.dev>
References: <354183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354183#issuecomment-2467807247
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial findings suggest that Python 3.11 is going to work (the [last version to include distutils](https://docs.python.org/3.10/whatsnew/3.10.html#distutils-deprecated)). We're just reprovisioning a machine to confirm and will make a [follow-up PR](https://github.com/NixOS/nixpkgs/pull/355176).
