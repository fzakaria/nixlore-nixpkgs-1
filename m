From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed-editor: Bus error (core dumped)
Date: Fri, 17 May 2024 15:35:44 +0000
Message-ID: <312266.c2117863517@nixpkgs.nixlore.dev>
In-Reply-To: <312266@nixpkgs.nixlore.dev>
References: <312266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312266#issuecomment-2117863517
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error message seems to imply it failed trying to parse your `~/.config/zed/settings.json`. Maybe make sure that file exists and is valid JSON, to work around it?
