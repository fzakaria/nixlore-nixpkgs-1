From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: Failed to load steamui.so
Date: Tue, 25 Feb 2025 15:52:13 +0000
Message-ID: <384622.c2682468206@nixpkgs.nixlore.dev>
In-Reply-To: <384622@nixpkgs.nixlore.dev>
References: <384622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384622#issuecomment-2682468206
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please post the minimum NixOS configuration with which you can reproduce the issue (e.g. in a VM). Remove any section of your NixOS config that isn't strictly necessary to reproduce the issue and then reproduce the issue.

Note that you need a larger than default `virtualisation.diskSize` for Steam to be able to download and run.

If by that process you find that you are no longer able to repro, then the issue is in your NixOS configuration, not NixOS.  
If not, we have a much more bounded set of things we need to check.

If this used to work, please post the nixpkgs revision with which it worked. If you are able, please attempt a first-parent git bisect so that we know which PR caused this issue.
