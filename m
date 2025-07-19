From: "kenshineto" <kenshineto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unofficial-homestuck-collection: init at 2.7.2
Date: Sat, 19 Jul 2025 00:11:54 +0000
Message-ID: <395534.c3091291546@nixpkgs.nixlore.dev>
In-Reply-To: <395534@nixpkgs.nixlore.dev>
References: <395534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395534#issuecomment-3091291546
X-GitHub-Login: kenshineto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy 

As per my previous comment, no we do not need `gtk3` etc. dependencies.

The license has been changed to `gpl3Only`. I think the non free fonts are in the asset pack if im not mistaken, so not packaged here.

`leaveDotGit` was needed because `vue.config.js` was running git commands to get the git revision and branch. I changed this and thus `leaveDotGit` is no longer needed.

PhantomJS its not needed it seems. I made its `install.js` empty and it seems to just function. This means it should possibly work on ARM now.
