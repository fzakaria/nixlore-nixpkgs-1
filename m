From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: add storageLocation setting
Date: Sat, 12 Oct 2024 21:42:57 +0000
Message-ID: <347597.c2408707752@nixpkgs.nixlore.dev>
In-Reply-To: <347597@nixpkgs.nixlore.dev>
References: <347597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347597#issuecomment-2408707752
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if i understand StateDirectory correctly its name just defines what name it should have in `/var/lib`. 
I think we need to set ReadWritePath in case we want to select a non default storageLocation.

As you said that you are trying to use VM in an impermanence setup and want to move it, have you tested that out? 
I  suggest that we verify that the option does actually work instead of adding it (untested?) for possible future use, as others might fall into deep rabbit holes when trying to use that option.
