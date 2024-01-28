From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micro: fix clipboard issue
Date: Sun, 28 Jan 2024 14:05:25 +0000
Message-ID: <284202.c1913608104@nixpkgs.nixlore.dev>
In-Reply-To: <284202@nixpkgs.nixlore.dev>
References: <284202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284202#issuecomment-1913608104
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> By this logic, I can omit the `ddcutil` in the [ddcci-plasmoid](https://github.com/NixOS/nixpkgs/blob/31ad6501d7c15b3d4aabff6ac87b6c35d18875da/pkgs/development/python-modules/ddcci-plasmoid-backend/default.nix#L32) dependencies and say, install `ddcutil` yourself. And the widget will crash with a message "**ddcutil: No such file or directory**". What's the point of this extension if it doesn't work?
> Nix allows you to install packages in one line, without doing almost anything else. And you're suggesting we stop wrapping runtime dependencies because other distributions do the same?

The thing is, I'm your ddcutil example, the program does not work without that dependency, whereas here its an optional feature, almost like a plugin. Without this micro still works fine, but just uses an internal clipboard rather than the system one.
