From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 16.7.4 -> 16.8.1
Date: Fri, 02 Feb 2024 00:56:37 +0000
Message-ID: <280837.c1922592945@nixpkgs.nixlore.dev>
In-Reply-To: <280837@nixpkgs.nixlore.dev>
References: <280837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280837#issuecomment-1922592945
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like you lost the code that drops the rustc runtime dependency somewhere.

it's basically a copypaste of https://github.com/NixOS/nixpkgs/pull/283982 to `gitlab-glfm-markdown`.

should I open a new PR for that or do you want to?
