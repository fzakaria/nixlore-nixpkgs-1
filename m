From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] TiDB: 7.4.0 -> 8.1.0
Date: Sun, 09 Jun 2024 18:25:53 +0000
Message-ID: <317300.r2106329608@nixpkgs.nixlore.dev>
In-Reply-To: <317300@nixpkgs.nixlore.dev>
References: <317300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317300#pullrequestreview-2106329608
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please do atomic commits as required per our contributing guidelines[1](https://github.com/NixOS/nixpkgs/blob/8c810f6f55ed3175b54378707e283a0cb4ccd745/CONTRIBUTING.md#commit-conventions).

Here that could have been:
1. TiDB: move to pkgs/by-name
2. TiDB: 7.4.0 -> 8.1.0
3. TiDB: add makuru-dd to maintainers

In addition, there should be a separate PR to add you to maintainers-list.
