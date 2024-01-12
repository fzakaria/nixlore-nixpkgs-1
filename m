From: "LDprg" <LDprg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-open-6.7-545.29.02
Date: Fri, 12 Jan 2024 16:44:52 +0000
Message-ID: <280427.c1889628961@nixpkgs.nixlore.dev>
In-Reply-To: <280427@nixpkgs.nixlore.dev>
References: <280427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280427#issuecomment-1889628961
X-GitHub-Login: LDprg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling the open source kernel module seems to fix the problem.
