From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: nuke /usr/share/vulkan
Date: Tue, 14 Jan 2025 06:41:27 +0000
Message-ID: <373231.c2589148731@nixpkgs.nixlore.dev>
In-Reply-To: <373231@nixpkgs.nixlore.dev>
References: <373231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373231#issuecomment-2589148731
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so this is tripping a weird reentrancy bug in gamescope, but otherwise seems harmless, so I'm going to say this is a gamescope bug to not pile up hacks.
