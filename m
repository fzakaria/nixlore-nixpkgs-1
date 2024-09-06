From: "gaykitty" <gaykitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stargazer: 1.3.1 -> 1.1.3
Date: Fri, 06 Sep 2024 00:52:01 +0000
Message-ID: <339887.r2284380390@nixpkgs.nixlore.dev>
In-Reply-To: <339887@nixpkgs.nixlore.dev>
References: <339887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339887#pullrequestreview-2284380390
X-GitHub-Login: gaykitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is a downgrade. I believe the reason the bot made this error is because it assumes the most recent release is the latest version. This is likely true most of the time, but Stargazer also releases backport patch releases. And this time those tags were created after the patch to the latest freature release, which has already been merged.
