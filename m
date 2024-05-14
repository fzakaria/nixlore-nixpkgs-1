From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.netbox-plugin-prometheus-sd: init at 1.1.1
Date: Tue, 14 May 2024 13:36:40 +0000
Message-ID: <307786.c2110267476@nixpkgs.nixlore.dev>
In-Reply-To: <307786@nixpkgs.nixlore.dev>
References: <307786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307786#issuecomment-2110267476
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a solution for this issue, that I implemented in #311657. I added the `netbox.pythonVersion` passthru attribute, which we can use to enable or disable the imports check.
