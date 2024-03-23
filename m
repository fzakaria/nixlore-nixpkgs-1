From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hare: build framework decision
Date: Sat, 23 Mar 2024 12:08:54 +0000
Message-ID: <296169.c2016473218@nixpkgs.nixlore.dev>
In-Reply-To: <296169@nixpkgs.nixlore.dev>
References: <296169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296169#issuecomment-2016473218
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After @uninsane comments regarding why we should strive for a workflow using `stdenv.mkDerivation` instead of creating a new abstraction (https://github.com/NixOS/nixpkgs/pull/294881#issuecomment-1987499249), I'm +1 on the hook solution (https://github.com/NixOS/nixpkgs/pull/295155#issue-2180430070).
