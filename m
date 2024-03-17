From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-03-13
Date: Sun, 17 Mar 2024 11:36:20 +0000
Message-ID: <295458.c2002421990@nixpkgs.nixlore.dev>
In-Reply-To: <295458@nixpkgs.nixlore.dev>
References: <295458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295458#issuecomment-2002421990
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We still have significant amount of regressions:
https://hydra.nixos.org/eval/1805057?compare=1805055#tabs-now-fail

At a quick glance, lots due to the `python-updates` merge.
