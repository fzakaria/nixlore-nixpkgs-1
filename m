From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/vmagent: 24.11 vmagent is json when it needs to be yaml
Date: Tue, 01 Apr 2025 18:42:59 +0000
Message-ID: <394736.c2770377896@nixpkgs.nixlore.dev>
In-Reply-To: <394736@nixpkgs.nixlore.dev>
References: <394736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394736#issuecomment-2770377896
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the initial report it was minimal cut, likely due to having it open in a terminal, that was shorter than the log.
The new log contains everything, but sadly not much more information that is useful.

At the end its just saying that it can not unmarshal begining with line 1 to some `ScrapeConfig`
If the yaml does not contain secrets, you could share it, so that we could take a look, in case there are secrets you could also just change them to placeholder.


> Thanks for the help, and sorry for the noise!

You are welcome, from an outside perspective without knowing that it looks strange that its true! with 25.05 (and unstable already), there are some improvements on that side around the vm modules in nixpkgs and vmagent config is also pre-check prior activation (running vmagent with `-dryrun` and failing if it fails), which is a big win
