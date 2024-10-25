From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postgresql commands no longer working inside dockerTools
Date: Fri, 25 Oct 2024 20:21:16 +0000
Message-ID: <350128.c2438725911@nixpkgs.nixlore.dev>
In-Reply-To: <350128@nixpkgs.nixlore.dev>
References: <350128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350128#issuecomment-2438725911
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this a duplicate of #102962? There's some discussion about `contents` not being the right tool for the job in there. I didn't go through that in detail, but maybe you want to see whether there are alternative ways to write your flake?
