From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mill: 0.12.14 -> 1.0.4
Date: Thu, 17 Jul 2025 12:45:25 +0000
Message-ID: <425108.c3083938298@nixpkgs.nixlore.dev>
In-Reply-To: <425108@nixpkgs.nixlore.dev>
References: <425108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425108#issuecomment-3083938298
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should split this package into `mill-jvm` and `mill-graalvm-native`, since I've noticed that some systems (like the Debian 12 docker image) may not support running mill-graalvm-native.

Why wouldn't this work on Debian 12? Have you tested this?
