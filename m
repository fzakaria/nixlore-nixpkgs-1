From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Backrest: SSH executable not found when adding a repo
Date: Thu, 03 Jul 2025 19:35:26 +0000
Message-ID: <422004.c3033397594@nixpkgs.nixlore.dev>
In-Reply-To: <422004@nixpkgs.nixlore.dev>
References: <422004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422004#issuecomment-3033397594
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can wrap backrest with openssh so that it still works if `services.openssh.enable` isn't `true`.
