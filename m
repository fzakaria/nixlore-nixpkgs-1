From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krita: wrap with plugins, krita-plugin-gmic init at 3.2.4.1
Date: Thu, 15 Feb 2024 03:32:09 +0000
Message-ID: <285177.c1945309942@nixpkgs.nixlore.dev>
In-Reply-To: <285177@nixpkgs.nixlore.dev>
References: <285177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285177#issuecomment-1945309942
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I renamed the `plugins` attribute to `binaryPlugins` because we may one day add `pythonPlugins`.
