From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt 6 is unable to pick up plugins on non-NixOS
Date: Thu, 29 Feb 2024 02:18:52 +0000
Message-ID: <270028.c1970276591@nixpkgs.nixlore.dev>
In-Reply-To: <270028@nixpkgs.nixlore.dev>
References: <270028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270028#issuecomment-1970276591
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao hi, I have encountered a use-case where I have to use pkgs.replaceDependency. It correctly replaces paths in the wrapper which correctly prefixes QT_PLUGIN_PATH but sadly PATH has a preference so the globally installed plugin gets preferred over my changed one. Could the priority in the patch be changed?

PS: there's already an issue about that but for Qt 5 (#177558)
