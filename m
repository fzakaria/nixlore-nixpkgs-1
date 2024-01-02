From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] handheld-daemon: init at 1.1.0
Date: Tue, 02 Jan 2024 19:14:26 +0000
Message-ID: <277661.c1874438180@nixpkgs.nixlore.dev>
In-Reply-To: <277661@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661#issuecomment-1874438180
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You mean [this](https://github.com/NixOS/nixpkgs/pull/277661/files#diff-f464e6d989b2b7d3440aed1647719963646e20cbadd10466b7ccf7ecd5d2f411R19)?  It's been there since the beginning, but I guess the `%i` isn't working.

I can add a config value to pass in `userName`.
