From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt 6 is unable to pick up plugins on non-NixOS
Date: Thu, 29 Feb 2024 04:04:59 +0000
Message-ID: <270028.c1970357495@nixpkgs.nixlore.dev>
In-Reply-To: <270028@nixpkgs.nixlore.dev>
References: <270028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270028#issuecomment-1970357495
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are valid use cases for both ways: users might want to replace the wrapped plugins with the ones in their PATH.

Yeah? The logic with environment variables is usually local ones overriding global ones... Isn't the only use-case of plugins from PATH to be the last resort when QT_PLUGIN_PATH doesn't contain needed plugins?
