From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kabeljau: Disable on Darwin
Date: Sat, 21 Sep 2024 21:28:52 +0000
Message-ID: <343347.c2365326886@nixpkgs.nixlore.dev>
In-Reply-To: <343347@nixpkgs.nixlore.dev>
References: <343347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343347#issuecomment-2365326886
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it's trying to write to home. Have you tried to set HOME for just the Inkscape command to make it write to a temporary directory?
