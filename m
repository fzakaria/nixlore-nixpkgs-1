From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renode: use buildDotnetModule
Date: Tue, 17 Jun 2025 22:08:38 +0000
Message-ID: <413997.c2981974386@nixpkgs.nixlore.dev>
In-Reply-To: <413997@nixpkgs.nixlore.dev>
References: <413997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413997#issuecomment-2981974386
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having only the unstable version is not ideal; it would be preferable to include both stable and unstable versions. Additionally, I believe it's essential to implement automatic updates for Git revisions, allowing the process to occur automatically without manual intervention.

Is the reason we can't implement the changes you proposed to the stable version?
