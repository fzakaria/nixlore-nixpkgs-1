From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.7.2 -> 0.8.2
Date: Thu, 03 Apr 2025 18:02:00 +0000
Message-ID: <395559.c2776552958@nixpkgs.nixlore.dev>
In-Reply-To: <395559@nixpkgs.nixlore.dev>
References: <395559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395559#issuecomment-2776552958
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Issue is that that doesn't change anything when I rebuild it with that added. I'll look further into it later, but I think it's fine if that's part of another PR.

The issue is that the path `main` needs to be different here, I believe. Something like `cmd/jjui.version` or `cmd/jjui/main.version` or similar. However, for the last hour I have been testing every combination and cannot seem to get the flags right. There is no change in the `--version` output.
