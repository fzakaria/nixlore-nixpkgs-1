From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ibackep
Date: Sat, 03 Aug 2024 07:21:03 +0000
Message-ID: <331022.c2266608630@nixpkgs.nixlore.dev>
In-Reply-To: <331022@nixpkgs.nixlore.dev>
References: <331022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331022#issuecomment-2266608630
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a problem because we can simply use `mkDerivation`, and the dependencies are just flet and pymobiledevice3 (maybe there are others, but we can figure it out by looking at the import errors). The real problem is to package pymobiledevice3, which has a ton of dependencies that are not packaged yet.
