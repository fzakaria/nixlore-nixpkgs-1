From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] curl: apply 8.5.0 security fixes
Date: Tue, 09 Jan 2024 01:10:54 +0000
Message-ID: <279453.c1882111055@nixpkgs.nixlore.dev>
In-Reply-To: <279453@nixpkgs.nixlore.dev>
References: <279453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279453#issuecomment-1882111055
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea was that whoever touches the patches can `git am` the series in the correct order. But yeah, mixed feelings about the idea.

I think the way it is now, is simpler to manage for people backporting these changes (`git am`, `git format-patch`), but the patch names make less sense for the average Joe, who watches the build log.
