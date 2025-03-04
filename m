From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.3.11 -> 0.3.14-3
Date: Tue, 04 Mar 2025 00:45:55 +0000
Message-ID: <386864.c2695899209@nixpkgs.nixlore.dev>
In-Reply-To: <386864@nixpkgs.nixlore.dev>
References: <386864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386864#issuecomment-2695899209
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a little iffy on the rename of `lm-studio`, 'cause it might break stuff for some folks, but I'm not strongly against it.

I'm not sure why it was renamed from the source, maybe to match the package name?
~~~
ls /nix/store/*lm*extracted/lm-studio
/nix/store/8bpzvmlm54r83v8ynqihrn69w7v0d80m-lmstudio-0.3.11-extracted/lm-studio
/nix/store/f9l455zqngp7qwqhpfz2fzvbz0jwdhkz-lmstudio-0.3.6-extracted/lm-studio
/nix/store/gknfnzhkfv4slbjkqd7qcf05fn1hfsgq-lmstudio-0.3.10-extracted/lm-studio
~~~
