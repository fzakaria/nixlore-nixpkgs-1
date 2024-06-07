From: "useranon350" <useranon350@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-settings: add libraries to runpath
Date: Fri, 07 Jun 2024 23:31:21 +0000
Message-ID: <318131.c2155693763@nixpkgs.nixlore.dev>
In-Reply-To: <318131@nixpkgs.nixlore.dev>
References: <318131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318131#issuecomment-2155693763
X-GitHub-Login: useranon350
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be preferable to add libXv to the runtime dependencies to get rid of the manual ${libXv}/lib? I didn't change it to maintain the minimal set of the changes needed to fix the runtime library errors.
