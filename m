From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/33]_rocmPackages.*_5.7.1=E2=86=92_6.0.2?=
Date: Thu, 21 Mar 2024 20:31:20 +0000
Message-ID: <287846.c2013673805@nixpkgs.nixlore.dev>
In-Reply-To: <287846@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846#issuecomment-2013673805
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm running this PR + a patch to ollama and it works very well.
> 
> What's left before we can land this?

* If there is some good way to mark ROCm 5.7 as deprecated I would still like to do that: https://github.com/NixOS/nixpkgs/pull/287846#issuecomment-1975496324. If not, i guess we have to skip that.
* ~I would like to add myself to the ROCm team in `maintainers/team-list.nix`.~ DONE
* I assume that `migraphx` not building is acceptable and
* https://github.com/NixOS/nixpkgs/issues/276846 can be looked at later.


In terms of review I have pinged Tungsten842 again and I guess also pinging the maintainers for review would be a good idea.

EDIT: ~Maybe also redo the initial file copying like this https://stackoverflow.com/a/46484848, so that the history of those files is preserved~. DONE
