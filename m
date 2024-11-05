From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.muren-nvim: init at 2023-08-26
Date: Tue, 05 Nov 2024 14:45:19 +0000
Message-ID: <353828.c2457367370@nixpkgs.nixlore.dev>
In-Reply-To: <353828@nixpkgs.nixlore.dev>
References: <353828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353828#issuecomment-2457367370
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems like the plugin doesn't need a setup function. can we add a small check `vimCommandCheck = "MurenToggle";` ? it helps when debugging too, so that you dont have to look for what to test.

It fails with:
```
Check whether the following modules can be imported: MurenToggle
Entering Ex mode.  Type "visual" to go to Normal mode.
:if exists(":MurenToggle") == 2

:  cquit 0
:  else
:  cquit 1
```
