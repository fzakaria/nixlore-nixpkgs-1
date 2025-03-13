From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash: Make it possible to set alternative LS_COLORS
Date: Thu, 13 Mar 2025 11:40:49 +0000
Message-ID: <389316.r2681562823@nixpkgs.nixlore.dev>
In-Reply-To: <389316@nixpkgs.nixlore.dev>
References: <389316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389316#pullrequestreview-2681562823
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oof, you should never use commit hash as version.

For repos that do not have a release tag, you need to use the following versioning scheme.

`0-unstable-YYYY-MM-DD` where the date is of the commit you are using.
