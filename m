From: "MrScriptX" <MrScriptX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel panic on kernel 6.1.63 NixOS version 23.05
Date: Mon, 27 Nov 2023 07:54:31 +0000
Message-ID: <269603.c1827308880@nixpkgs.nixlore.dev>
In-Reply-To: <269603@nixpkgs.nixlore.dev>
References: <269603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269603#issuecomment-1827308880
X-GitHub-Login: MrScriptX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some digging around, authentication issues have nothing to do with the kernel issue. I'm confident the kernel panic is a specific bug to 6.1.63 kernel update. I'll open new issue regarding sudo and su authentication process.
