From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copilot-language-server: init at 1.273.0
Date: Wed, 19 Feb 2025 11:15:34 +0000
Message-ID: <381276.c2668333543@nixpkgs.nixlore.dev>
In-Reply-To: <381276@nixpkgs.nixlore.dev>
References: <381276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381276#issuecomment-2668333543
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I just added darwin as supported platforms (both arm and x86). While linux arm isn't officially supported, I added it and maybe someone can test it?
> 
> `aarch64-linux` seems not supported because there are no linux arm binary in `native` directory.
> 
> https://www.npmjs.com/package/@github/copilot-language-server?activeTab=code

You are totally right, I just removed it now :)
One can also try to run it via node for different architectures, according to the README:
`node ./node_modules/@github/copilot-language-server/dist/language-server.js --version`
