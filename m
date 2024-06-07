From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mujoco: improve derivations
Date: Fri, 07 Jun 2024 17:17:14 +0000
Message-ID: <317947.c2155229948@nixpkgs.nixlore.dev>
In-Reply-To: <317947@nixpkgs.nixlore.dev>
References: <317947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317947#issuecomment-2155229948
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a `glm` task and a low-hanging Python-task. That should be everything: packaging MJX warrants its own issue, but perhaps we should make clear what isn't packaged? Would it make sense to have that in the package description?

And for the sake of control: is there significant reason to pin non-numerical packages also? Today that is `cereal` and `spdlog`.
